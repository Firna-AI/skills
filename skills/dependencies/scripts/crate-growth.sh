#!/usr/bin/env bash
# Print the packages that the build graph of each workspace crate gains and
# loses against the merge base. The build graph of a crate is the output of
# `cargo tree -p <crate> -e normal,build`, so dev-dependencies do not count.
# The "after" side is the working tree, with uncommitted changes. The
# "before" side is the merge base of HEAD and the base ref, extracted into a
# temporary directory. Run it from the directory of the Cargo workspace.
# Like a build, cargo can update Cargo.lock after a manifest edit.
# Usage: crate-growth.sh [base-ref]   (default: origin/main)
set -euo pipefail
base_ref="${1:-origin/main}"

if ! git rev-parse --show-toplevel > /dev/null 2>&1; then
  echo "not inside a Git repository" >&2
  exit 1
fi
if [[ ! -f Cargo.toml ]]; then
  echo "no Cargo.toml here; run from the directory of the Cargo workspace" >&2
  exit 1
fi
if ! base="$(git merge-base HEAD "$base_ref")"; then
  echo "no merge base of HEAD and $base_ref" >&2
  exit 1
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/before" "$tmp/after" "$tmp/tree"
prefix="$(git rev-parse --show-prefix)"
git -C "$(git rev-parse --show-toplevel)" archive "$base" | tar -x -C "$tmp/tree"
before_dir="$tmp/tree/$prefix"
after_dir="$PWD"

# members <dir> <out>: write "name version" for each workspace crate. An
# empty file means that the side has no Cargo workspace.
members() {
  if [[ ! -f "$1/Cargo.toml" ]]; then : > "$2"; return; fi
  (cd "$1" && cargo tree --workspace --depth 0 --prefix none -e normal,build) \
    | awk 'NF >= 2 && $2 ~ /^v/ { print $1, substr($2, 2) }' | sort -u > "$2"
}

# graph <dir> <name> <version> <out>: write the sorted package list of the
# build graph of one crate, as "name vX.Y.Z", without paths or markers.
graph() {
  (cd "$1" && cargo tree -p "$2@$3" -e normal,build --prefix none) \
    | awk 'NF >= 2 && $2 ~ /^v/ { print $1, $2 }' | sort -u > "$4"
}

if ! members "$before_dir" "$tmp/before.members"; then
  echo "cargo tree failed at the merge base $base" >&2
  exit 1
fi
members "$after_dir" "$tmp/after.members"

echo "base: $(git rev-parse --short "$base") (merge base of HEAD and $base_ref)"
changed=0
total=0
unchanged=""
names="$(cut -d ' ' -f 1 "$tmp/before.members" "$tmp/after.members" | sort -u)"
for name in $names; do
  total=$((total + 1))
  : > "$tmp/before/$name"
  : > "$tmp/after/$name"
  note=""
  version="$(awk -v n="$name" '$1 == n { print $2 }' "$tmp/before.members")"
  if [[ -n "$version" ]]; then
    graph "$before_dir" "$name" "$version" "$tmp/before/$name"
  else
    note=" (new crate)"
  fi
  version="$(awk -v n="$name" '$1 == n { print $2 }' "$tmp/after.members")"
  if [[ -n "$version" ]]; then
    graph "$after_dir" "$name" "$version" "$tmp/after/$name"
  else
    note=" (removed crate)"
  fi
  comm -13 "$tmp/before/$name" "$tmp/after/$name" > "$tmp/gained"
  comm -23 "$tmp/before/$name" "$tmp/after/$name" > "$tmp/lost"
  if [[ ! -s "$tmp/gained" && ! -s "$tmp/lost" ]]; then
    unchanged="$unchanged${unchanged:+, }$name"
    continue
  fi
  changed=$((changed + 1))
  echo
  printf '## %s%s: %d -> %d packages, %d gained, %d lost\n' "$name" "$note" \
    "$(wc -l < "$tmp/before/$name")" "$(wc -l < "$tmp/after/$name")" \
    "$(wc -l < "$tmp/gained")" "$(wc -l < "$tmp/lost")"
  sed 's/^/+ /' "$tmp/gained"
  sed 's/^/- /' "$tmp/lost"
done
echo
if [[ -n "$unchanged" ]]; then echo "unchanged: $unchanged"; fi
echo "crates with a changed build graph: $changed of $total"
