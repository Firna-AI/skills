---
name: documentation
description: Use before you write or edit a README, a doc under docs/, a protocol doc, or a code comment, before you add a rule to AGENTS.md, when a change could leave a doc stale, when the code and a protocol doc disagree, when you decide where a sentence belongs, and when a change or a review option conflicts with a protocol doc.
---

# Documentation

Docs under `docs/`, protocol docs, mockups, and every `README.md` are part
of the spec. Keep them aligned with the behaviour of the implementation in
the same change. A doc is stale when it contradicts the code. A doc that is
silent on a detail is not stale. When a change removes or renames anything,
search `docs/`, `plans/`, and every `README.md` for its name, as the
`git-commit` skill says. The `mockups` skill gives the rules for mockups.

Pending behaviour is behaviour that a plan or a follow-up item records,
and that an open milestone or follow-up item builds. A doc that states
pending behaviour is not stale. When that milestone or item is complete,
a difference that remains is stale.

## The home of each kind of content

Each fact lives in one place. Other docs link to it.

| Content | Home |
| --- | --- |
| A requirement: observable behaviour at a boundary | The protocol doc |
| A decision in force, with the rejected alternative and the reason | The protocol doc, next to its requirement |
| Components, their responsibilities, and their boundaries | The architecture doc |
| Entry points into the code: files, types, functions | The crate or area `README.md`, under `### Key Code` |
| A rule for work on one application, package, or feature | The `README.md` next to its code |
| A rule for work across the repository | The repository `AGENTS.md`, under `## Repository rules` |
| How the code works: mechanics, call order, module layout | The code and its doc comments |
| The design of one change, its dated decisions, and history | The plan under `plans/` while the change is open, then the pull request description |
| Work that waits until after the merge | A follow-up item under `plans/follow-ups/` |
| Which behaviour of a page is not built yet, and which work builds it | A status line below the title of that page |
| Cases and examples | The tests |
| An API surface, a schema, a type list | Generated reference |

## READMEs and code comments

A `README.md` or a code comment holds no decision number, decision
status, milestone name, or branch status. A `README.md` also holds no
plan reference. The link of a status line is the one exception, as
"Status lines" below says. Write one of these instead:

- A current fact about the code, for example:
  "Production code does not call these boundaries yet."
- A link to the protocol doc that holds the requirement.

A plan holds its decisions and milestones. A protocol doc can cite a
decision number next to a requirement.

## Workspace README

- A summary of the key features, not a list of every feature.
- User-facing interface docs: CLI, API, and similar.
- Developer get-started steps.
- Key code entry points.
- Links to the architecture doc and the protocol docs.

Read the `README.md` of your area before you change it. Add new useful
context to it in the same change.

## Rust crate READMEs

- Write every crate `README.md` as user-facing documentation fit to
  publish on crates.io.
- Start with a short statement of what the crate is for, where it fits in
  the workspace, and when a caller should depend on it.
- Document the public behaviour and the integration boundary, not only
  internal details.
- Include these sections, in this order: `## Responsibilities`,
  `## What This Crate Does`, `## Quick Start`, `## Development`,
  `### Key Code`, `### Related Docs`.
- `## Quick Start` includes example code or runnable commands, not only
  prose.
- `### Key Code` names the entry points: the files, types, and functions
  that a reader opens first, each with one sentence on what it does. This
  is the home of code references, so that protocol docs do not need them.
  Update it when an entry point moves or changes.
- `### Related Docs` links to the protocol docs and the architecture doc
  that the crate implements.
- For a binary crate or a user-facing tool, document the CLI or external
  interface, not only the internal architecture.
- Keep examples aligned with the real public API and current behaviour. Do
  not describe internals that callers cannot use directly.
- Keep crate READMEs short: main use cases and boundaries, not every file
  or minor feature.
- Name the important neighbouring crates and explain each boundary, so
  that ownership is clear.

## Docs (`docs/`)

- Fix a stale doc in the same change.
- A legal page, such as the Terms or the Privacy Policy, follows the
  behaviour of the product. Read the section "Legal pages" in the outcome
  rules of the `decisions-and-findings` skill when a change affects what
  the pages state, or when a statement is missing. Update the pages in the
  same change, without a question.
- Docs are consistent with themselves: no conflicting statements.
- Docs may be nested in multiple directories.
- A gap in the requirements found during implementation is a decision
  when it passes the decision test in the `decisions-and-findings` skill.
  See "Protocol docs change with the behaviour" below.

## Architecture docs

An architecture doc describes the structure that no single piece of code
shows: the components of the system, the responsibility of each, the
boundaries between them, and the flow of data across the boundaries. It
lives under `docs/`, for example `docs/architecture.md` or
`docs/architecture/<area>.md`.

- Describe components and their responsibilities, not modules, files, or
  functions. Code-level structure goes stale on every refactor. A component
  boundary does not.
- Keep few architecture docs: one for the system, and one for a large area
  when the system doc passes the length target.
- Update an architecture doc when a component, a responsibility, or a
  boundary changes. A change inside a component needs no update.
- Apply the same length target as protocol docs.

## Generated reference

Reference content lists what exists: an API surface, a schema, a type list,
a command list. Hand-written reference drifts on every addition.

- When a generator exists, generate the reference from the code and commit
  the output. The `shared-types` skill gives the generators for types that
  cross between Rust and TypeScript, and utoipa gives the OpenAPI document
  for an HTTP API.
- Keep in prose only the semantics that a generator cannot express, such as
  idempotency, authorization, and ordering rules. These are requirements and
  belong in the protocol doc.
- Do not hand-edit generated output. Regenerate it in the same change as
  the code.

## Protocol docs (`docs/protocol`), the specs

A protocol doc holds the requirements and the decisions in force for one
area. Each requirement in it comes from the user's request or a user
decision. The post-push review checks the behaviour of the code against
it. So every change to a protocol doc changes a requirement or a decision,
and is worth a review.

- A requirement states observable behaviour at a boundary: an interface, a
  wire format, a state transition, an error, a limit, or what a user sees.
  Write one requirement in each sentence.
- Apply this test to every sentence: could a different implementation
  satisfy the sentence? If yes, the sentence is a requirement and stays. If
  no, it describes the implementation. Move it to its home in the table
  above.
- A decision in force stands next to the requirement that it explains. Give
  the choice, the rejected alternative, and the reason, in one or two
  sentences. It stops an agent from proposing the rejected alternative
  again.
- Do not keep a dated decision log in a protocol doc. The plan holds the
  dated record of each decision. When the change deletes its plan, the
  pull request description keeps that record. When a later decision
  supersedes an earlier one, that record holds the history, and the
  protocol doc shows only the decision in force.
- Do not name source files, functions, hooks, modules, or internal call
  order. Do not record history, such as what the code did before a change.
  Do not give implementation tips. Do not list every case: state the rule
  once and let the tests hold the cases.
- A protocol doc is complete when a reader can tell, for every behaviour at
  the boundary, whether the code meets the requirements. It does not say
  how the code meets them.
- Keep each doc short, about 250 lines. When you touch a doc that passes
  the target, split it into linked pages in the same change.
- When a protocol doc that you touch still names code or describes
  mechanics, move that content to its home in the same change.
- The documentation milestone of every plan writes the requirements and
  the decisions for the work that follows. It comes directly after the
  mockup milestone, or first when the plan has no mockup work. See the
  `plans` skill.
- When a bug reaches a review or production, check whether a requirement
  was missing or unclear. Propose the missing or clearer requirement as a
  decision with the other decisions of the task. After the user chooses the
  requirement, update the doc as "Protocol docs change with the behaviour"
  below says.

## Protocol docs change with the behaviour

Protocol docs describe the current requirements. They are not fixed rules.

- A change that keeps the behaviour at the boundary needs no protocol doc
  change, however much the code changes.
- A change to the behaviour changes a requirement.
- A requirement change is a decision for the user. Propose it when the
  implementation finds that a requirement is wrong or worse than an
  alternative that you recommend. Propose it also when a requirement is
  silent on a behaviour at the boundary. Use the layout of the
  `decisions-and-findings` skill, with the other decisions of the task. Do
  everything that does not depend on it first. Until the user answers,
  change neither the behaviour nor the doc.
- A line that lists what a legal page states changes with that page. It
  needs no answer from the user, as the section "Legal pages" in the
  outcome rules of the `decisions-and-findings` skill says.
- After the user answers, update the protocol doc in the same change as
  the behaviour. In a plan, the answer can come after the documentation
  milestone, and a later milestone can build the change. Then update the
  doc in the commit that records the answer, so that no reader depends on
  the old requirement. Until that milestone is complete, the change is
  pending behaviour. The status line of the doc names the new behaviour
  and links that milestone. See "Status lines" below.
- A detail that a requirement settles but does not spell out is not a
  gap. Apply the decision test in the `decisions-and-findings` skill.
  Make and record the call as the test says.
- When the code and a protocol doc disagree, do not assume that the doc is
  right. Decide on the merits which side is right, then change the other
  side to match it. Pending behaviour is not such a disagreement.
- Do not drop an option, rank it lower, or recommend a different option
  only because it conflicts with a protocol doc. Include the doc update in
  that option and in its effort.
- The decision test in the `decisions-and-findings` skill and the
  deletion audit in the `git-commit` skill still apply. They send some
  options to the user. Recommend such an option on its merits, and let the
  user decide.

## Status lines

A status line is one line directly below the title of a page. It says
which behaviour of the page is not built yet. Every protocol doc that
states pending behaviour starts with a status line, in every repository.
The repository `AGENTS.md` names the other kinds of page that can carry
a status line. Other pages carry none.

- Add the line in the commit that makes a protocol doc state pending
  behaviour. That commit can be:
  - a commit of the documentation milestone of a plan,
  - the commit that records a change of a requirement,
  - the commit that adds a follow-up item to build behaviour that the
    doc states.
- When a page that has a status line gets more pending behaviour, add
  that behaviour to the line.
- Link the heading of the plan milestone, or the follow-up item, that
  owns the missing behaviour. Do not link the plan as a whole. The exact
  link lets the commit that ends the work find the line. When the line
  names more than one missing behaviour, link the owner of each.
- The page has no other link to that milestone or item.
- When the line links a follow-up item, add the page to the
  **Done when** field of that item.
- Remove the line when the behaviour exists. When only part of it exists,
  narrow the line to the part that is still missing. The `plans` skill
  says which commit does this.
