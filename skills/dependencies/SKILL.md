---
name: dependencies
description: Use before you add, replace, upgrade, or remove a crate, an npm package, a system library, a build tool, or a CI action, before cargo add, npm install, or an edit of the dependencies or features in a manifest, when you weigh a library against your own code, and when moved-in code brings its own dependencies.
---

# Dependencies

A dependency is code or a tool that the repository uses but does not own.
Its cost often comes later and in another place: a release binary that
does not start, a missing licence notice, a secret in CI, or a second copy
of a stack. Use this skill at the moment of the choice, before you build
code around the dependency.

## When the skill applies

- You add, replace, or remove a direct dependency.
- You upgrade a dependency across a major version, or change its features
  or its default features.
- You move in code from another repository that brings its own
  dependencies.

A lockfile refresh inside the allowed versions, with no feature change, is
out of scope. An external service or API is a design choice for a
brainstorm and a protocol doc, not for this skill.

[references/ecosystems.md](references/ecosystems.md) gives the commands and
the files for Rust, npm, system libraries, and CI actions. Use local tools
first. Use registry pages and advisory databases when the network allows.

## 1. The need

Find the cheapest way to meet the need. Check in this order:

1. The standard library of the language.
2. A dependency that the repository already has. Use the same crate or
   package for the same need. Do not add a second TLS or crypto provider,
   HTTP client, async runtime, or test framework.
3. Your own code. Write it when the job is small and stable, and when the
   dependency would bring much more than the job needs. A short function
   that you own costs less than a package and its transitive packages.
4. A new dependency.

Take a new dependency when the job is large, hard to get right, or changes
with outside standards. Examples are cryptography, parsers of formats that
others define, database drivers, and protocol clients. Do not write your
own cryptography.

## 2. The candidate

Compare at least two candidates when more than one exists. For each
candidate, check these signals:

- **Identity:** the exact name from the project's own docs, on its official
  registry. Code models suggest names of packages that do not exist, and
  attackers register such names. Confirm that the registry entry links to
  the real source repository.
- **Activity:** the date of the last release and the last commit, and how
  the maintainers answer issues and pull requests.
- **Adoption:** downloads on the registry, GitHub stars, and the number of
  dependents. Stars are a weak signal alone. Downloads and dependents show
  real use.
- **Maintainers:** one person or a team, and an organisation behind it.
- **Security:** open advisories, and how fast past advisories got a fix.
- **Size:** the number of transitive packages it adds.
- **Licence:** see the licence section below.
- **Fit:** the minimum toolchain version, and the platforms that it
  supports.

Do not add a candidate when one of these holds:

- The repository is archived, or the package is marked deprecated.
- It has an open advisory with no fixed version.
- Its licence is unknown.

A candidate with no release and no commit in the last two years, or with
one maintainer and few dependents, needs a stronger reason. Give that
reason in the record.

## 3. What it brings into the build

- List the transitive packages that it adds to the build of each crate or
  package that gains it, and of each shipped artifact that builds it. Look
  for a package that duplicates one that the repository already has, at
  another version.
- In a Rust workspace, run
  [scripts/crate-growth.sh](scripts/crate-growth.sh) from the workspace
  directory. It prints the packages that the build graph of each crate
  gains and loses against the merge base. Do not count the new packages in
  the lockfile or in the tree of the whole workspace. These counts miss a
  package that another crate already builds.
- Turn off the default features. Turn on only the features that the code
  uses.
- Find native code: a crate that compiles or links a C library, or an npm
  package with an install script or a prebuilt binary.
- A Git source or a private registry needs a secret in each CI and release
  job. Raise it as a decision.

## 4. What the shipped artifact needs and owes

A shipped artifact is what the repository gives to users or to other
repositories: a release binary, a published package, or a crate that
another repository pins. Read where the product runs in the protocol doc
or the `README.md`: the platforms and their minimum versions. When no doc
states them, report a spec gap as a finding.

- **Native libraries.** When a dependency compiles or links a C library and
  the artifact runs on machines that the repository does not control, do
  one of these:
  1. Turn on the feature that compiles the bundled copy, such as
     `vendored`, `bundled`, or `static`. Add its licence notice.
  2. Raise a decision when no bundled copy exists or the bundled copy
     does not fit.

  Do not rely on the libraries of the build machine. Example: `git2`
  without its `vendored-libgit2` feature links the system libgit2 when the
  build machine has one, and `libz-sys` links the system zlib in the same
  way. The release binary then needs these libraries on each user's
  machine, and no test fails.
- **Consumers inherit:** features, peer dependencies, a minimum toolchain
  version, and a second copy of a shared package.

## Licences

Read the licence of all code that the dependency adds to a shipped
artifact, also of each new transitive package. For a native crate, read
the licence of the C code that it compiles in, not only the licence field
of its manifest. `libgit2-sys` declares MIT OR Apache-2.0, but it compiles
in libgit2, which is GPL-2.0 with a linking exception.

- Accept without asking: MIT, Apache-2.0, BSD-2-Clause, BSD-3-Clause, ISC,
  and Zlib. A choice of licences, such as MIT OR Apache-2.0, passes when
  one of them is on this list.
- Raise each other licence, and each unknown licence, as a decision for
  the user.
- Name the notices that the artifact must carry for compiled-in code.

A dependency that never ends in a shipped artifact, such as a test crate,
a dev tool, or a CI action, needs no licence decision. Name its licence in
the record.

## The record

Record each new or changed dependency as a design call: in the plan, or in
the pull request description when no plan exists. Always give every label.
Write "none" when a label has nothing.

```markdown
- **Dependency:** <name, version range, and kind: crate, npm package, system library, tool, or CI action>
- **Need:** <what it does. Why the standard library, an existing dependency, or your own code does not do it>
- **Candidates:** <each other candidate and why it lost>
- **Signals:** <last release, last commit, downloads or stars, maintainers, open advisories>
- **Brings:** <for each crate or package whose build grows: the package count before and after. Each native library with how it links: bundled or system>
- **Artifact needs:** <libraries or tools on a user's machine, or "none">
- **Licence:** <the licences of the code it adds, and the notices that the artifact must carry>
- **Consumers inherit:** <features, peers, or a minimum version, or "none">
```

## When the user decides

The decision test of the `decisions-and-findings` skill applies. These
cases go to the user:

- a licence that is not on the list, or an unknown licence,
- a native library with no bundled copy, for an artifact that runs on
  machines that the repository does not control,
- a new secret, a new setup step, or a new check in CI or the release,
- a new peer dependency or a higher minimum version for consumers of a
  published package,
- a candidate that fails a signal above, when no candidate passes.

Each other choice is a design call with its record.

## Checklist

- [ ] The standard library, an existing dependency, and your own code
      were checked before a new dependency.
- [ ] Each candidate's identity, activity, adoption, security, and
      licence were checked.
- [ ] The growth of each build that gains the dependency was measured,
      not the lockfile count.
- [ ] The default features are off, and only the used features are on.
- [ ] Each native library is bundled, or a decision covers it.
- [ ] Each licence is on the list, or a decision covers it.
- [ ] The record gives every label.
