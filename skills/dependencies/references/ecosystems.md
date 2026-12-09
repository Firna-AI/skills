# Ecosystem detail

Commands and files that give the facts of the record. Use the tools that
the repository already has. Each command reads and changes nothing, except
where this file says so.

## Rust

- **Where a crate comes from:** `cargo tree -i <crate>` shows each path to
  the crate. `cargo tree -d` lists crates at two versions.
- **What it adds:** the build graph of a crate is
  `cargo tree -p <crate> -e normal,build`. The script `crate-growth.sh` in
  the `scripts/` folder of this skill compares the build graph of each
  crate of the workspace at the merge base and in the working tree. Run it
  from the workspace directory, with the base branch as its argument when
  the base is not `origin/main`. Like a build, it can update `Cargo.lock`
  after a manifest edit. Do not use the new `[[package]]` entries in
  `Cargo.lock`, a diff of `cargo tree --workspace`, or a tree with
  `--prune`. Each one misses a package that another crate already builds.
- **Features:** `cargo tree -e features -i <crate>` shows which features are
  on and why. Declare the crate with `default-features = false` and list
  the features that the code uses.
- **Native code:** a crate whose name ends in `-sys`, a manifest with a
  `links` key, or a build script that calls `cc`, `cmake`, or `pkg-config`.
  Read the build script. Many such scripts link the system library first
  and compile the bundled copy only when a feature asks for it.
- **Bundled features:** look in the manifest of the crate for a feature
  such as `vendored`, `bundled`, or `static`. A wrapper crate can name it
  differently, such as `vendored-libgit2` in `git2`.
- **Licence:** the `license` field from `cargo metadata --format-version 1`.
  For a native crate, read the licence files of the C sources that it
  ships.
- **Minimum Rust version:** the `rust-version` field of the manifest.
- **Advisories:** the RustSec database at <https://rustsec.org>.
- **Signals:** the crates.io page gives downloads, the release dates, and
  the dependents. The source repository gives the last commit, the stars,
  and the issues.

## npm

- **Where a package comes from:** `npm explain <package>` or
  `npm ls <package>`.
- **Facts:** `npm view <package> license repository time maintainers
  dependencies peerDependencies` gives the licence, the source, the
  release dates, and what it asks for.
- **Kind:**
  - `dependencies` ships with the package, and each consumer of a
    published package installs it.
  - `devDependencies` serves the build and the tests only.
  - `peerDependencies` asks each consumer to install the package.
  - `optionalDependencies` can be missing on some machines.
- **Install scripts:** `npm view <package> scripts` shows `preinstall`,
  `install`, and `postinstall`. An install script runs code on each
  machine that installs the package. A prebuilt binary or `node-gyp` is
  native code.
- **Size in a browser bundle:** check that the bundler can drop the unused
  parts. Compare the bundle size before and after.
- **Advisories:** `npm audit`, or the GitHub Advisory Database.
- **Signals:** the weekly downloads on npmjs.com, the release dates from
  `npm view <package> time`, and the stars and the issues of the source
  repository.

## System libraries and tools

- A library or a tool that a setup script, a CI image, or a release
  machine installs is a dependency of the build. Check that each supported
  build machine and each CI runner has it, at the version that the build
  needs.
- A library that a shipped binary links at run time is a dependency of
  the user's machine. Check what a binary links:
  - Linux: `readelf -d <binary>`, the `NEEDED` lines, or `ldd <binary>`.
  - macOS: `otool -L <binary>`.
  - Windows: `dumpbin /dependents <binary>`.

## CI actions

- An action runs with the token and the secrets of its job. Check who
  owns it: the CI provider, the project of the tool, or a single person.
- Follow the way the repository already refers to actions, by tag or by
  commit.
