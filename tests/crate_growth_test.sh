#!/usr/bin/env bash
# Tests for skills/dependencies/scripts/crate-growth.sh: the packages that
# each crate gains and loses, uncommitted changes, a workspace in a
# subdirectory, paths and repeat markers in the cargo output, new and removed
# crates, the merge base, and the missing workspace. A fake cargo prints the
# files members.txt and tree-<crate>.txt of the directory where it runs.
set -euo pipefail
# shellcheck source=tests/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

crate_growth() { "$repo_under_test/skills/dependencies/scripts/crate-growth.sh" "$@"; }

make_growth_fixture() {  # make_growth_fixture <dir>: a repo with a fake workspace in rust/
  mkdir -p "$1/bin"
  cat > "$1/bin/cargo" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
[[ "$1" == tree ]] || exit 1
shift
while (( $# > 0 )); do
  case "$1" in
    --workspace) cat members.txt; exit 0 ;;
    -p) crate="${2%@*}"; cat "tree-$crate.txt"; exit 0 ;;
    *) shift ;;
  esac
done
exit 1
EOF
  chmod +x "$1/bin/cargo"
  export PATH="$1/bin:$PATH"
  ws="$1/repo/rust"
  mkdir -p "$ws"
  git_t init -q "$1/repo"
  echo '[workspace]' > "$ws/Cargo.toml"
}

write_crate() {  # write_crate <name> <package lines...>: add a crate and its graph
  local name="$1"
  shift
  echo "$name v0.1.0 ($ws/$name)" >> "$ws/members.txt"
  printf '%s\n' "$name v0.1.0 ($ws/$name)" "$@" > "$ws/tree-$name.txt"
}

commit_all() { git_t -C "$ws" add -A && git_t -C "$ws" commit -q -m "$1"; }

test_lists_gained_and_lost_packages_of_each_changed_crate() {
  local out expected
  make_growth_fixture "$1"
  write_crate config "serde v1.0.0" "toml v0.8.0"
  write_crate server "config v0.1.0 ($ws/config)" "serde v1.0.0 (*)" "toml v0.8.0"
  write_crate util "itoa v1.0.0"
  commit_all base
  git_t -C "$ws" checkout -q -b feature
  : > "$ws/members.txt"
  write_crate config "serde v1.0.0" "toml v0.9.0" "model v0.1.0 ($ws/model)" "uuid v1.2.0"
  write_crate server "config v0.1.0 ($ws/config)" "serde v1.0.0 (*)" "toml v0.9.0" "model v0.1.0 ($ws/model)" "uuid v1.2.0"
  write_crate util "itoa v1.0.0"
  out="$(cd "$ws" && crate_growth main)"
  expected="base: $(git -C "$ws" rev-parse --short main) (merge base of HEAD and main)

## config: 3 -> 5 packages, 3 gained, 1 lost
+ model v0.1.0
+ toml v0.9.0
+ uuid v1.2.0
- toml v0.8.0

## server: 4 -> 6 packages, 3 gained, 1 lost
+ model v0.1.0
+ toml v0.9.0
+ uuid v1.2.0
- toml v0.8.0

unchanged: util
crates with a changed build graph: 2 of 3"
  assert_eq "$expected" "$out" "report"
}

test_names_new_and_removed_crates() {
  local out
  make_growth_fixture "$1"
  write_crate old "itoa v1.0.0"
  write_crate keep
  commit_all base
  git_t -C "$ws" checkout -q -b feature
  : > "$ws/members.txt"
  write_crate keep
  write_crate fresh "ryu v1.0.0"
  commit_all change
  out="$(cd "$ws" && crate_growth main)"
  assert_contains "$out" "## fresh (new crate): 0 -> 2 packages, 2 gained, 0 lost
+ fresh v0.1.0
+ ryu v1.0.0" "new crate"
  assert_contains "$out" "## old (removed crate): 2 -> 0 packages, 0 gained, 2 lost
- itoa v1.0.0
- old v0.1.0" "removed crate"
  assert_contains "$out" "unchanged: keep" "unchanged list"
  assert_contains "$out" "crates with a changed build graph: 2 of 3" "count"
}

test_ignores_changes_on_the_base_branch_after_the_merge_base() {
  local out fork
  make_growth_fixture "$1"
  write_crate app "serde v1.0.0"
  commit_all base
  fork="$(git -C "$ws" rev-parse --short HEAD)"
  git_t -C "$ws" checkout -q -b feature
  git_t -C "$ws" checkout -q main
  write_crate app "serde v1.0.0" "tokio v1.0.0"
  commit_all "main moves ahead"
  git_t -C "$ws" checkout -q feature
  out="$(cd "$ws" && crate_growth main)"
  assert_contains "$out" "base: $fork (merge base of HEAD and main)" "base line"
  assert_contains "$out" "unchanged: app" "unchanged list"
  assert_lacks "$out" "tokio" "report"
}

test_fails_outside_a_cargo_workspace() {
  local out
  make_growth_fixture "$1"
  commit_all base
  if out="$(cd "$ws/.." && crate_growth main 2>&1)"; then fail "expected a failure"; fi
  assert_contains "$out" "no Cargo.toml here" "message"
}

run_all_tests
