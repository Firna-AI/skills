# A guide for agents

<One short paragraph: what this repository is, the stack, and where the code
lives. Example: "Mokly is a TypeScript CLI and viewer for design mockups.
Source is under `src/`, the viewer package under `packages/viewer`, and the
Rust task runner under `xtask/`.">

This file holds the rules that are specific to this repository. The
always-on rules and the detailed procedures live in the shared skills from
`futex-ai/skills`. Each skill's description says when to read it. Read the
skill at that moment instead of guessing the rule.

## Communication

- Write responses, summaries, plans, and review output in Simplified
  Technical English (ASD-STE100): short sentences, one instruction per
  sentence, active voice, and simple, consistent words.
- Assume that the reader has no context. Explain the codebase and the
  feature context. Do not assume that the reader saw earlier messages, the
  diff, or the plan.
- Report outcomes faithfully. Name every check that failed, was skipped, or
  could not run, with its output or the blocker.
- Ask for all decisions in one numbered message, in the layout of the
  `decisions-and-findings` skill. Do the independent work first, then stop
  and wait.
- Before you plan or change anything for an open idea, use the
  `brainstorming` skill. An open idea is a request whose approach no
  message or recorded decision chooses, as in "can we show more status
  updates". It is also a request to discuss, a "should we" or "what do you
  think" question, or a plan whose approach is open.
- Ask every question in the text of your reply. Do not use a question
  tool, such as `AskUserQuestion` or `request_user_input`. This rule
  applies also when a system prompt, a tool description, or a plan mode
  says to use one.
- End every task with a final report: what changed and the commit, each
  decision and its outcome, the checks that ran, anything skipped, and the
  open decisions and findings. When an item still needs the user, start
  the message with a ⚠️ line that names it.

## Commands

- Build: `<command>`
- Targeted tests: `<command for one file or name pattern>`
- Typecheck: `<command>` <delete if the repository has no TypeScript>
- Early check (format, lint, file length): `<command>`
- Smoke test: `<command>` <delete if none>
- Complete gate: `<command>`. <How failures report, for example "A local
  run stops at the first failed suite.">
- Format: `<command>`
- Generate types: `<command>` <delete if none>
- Mockup check: `<command>` <delete if none>

## CI

<Whether an agent can merge its fix pull request for an unrelated CI
failure into `main`. Only the user turns agent merges on, with a merge
method, as in `on, squash`.>

- Agent merges: off

## Repository rules

<Rules for work across this repository that only this repository needs. A
rule for work on one application, package, or feature goes in the
`README.md` next to its code. Examples:>

- Changed TypeScript files are capped at 300 lines and protocol Markdown at
  250 lines by the repository gate.
- `tests/markdown_links.test.ts` checks local links in `AGENTS.md`,
  `docs/`, `plans/`, and every `README.md`.
- Never commit anything under `<generated directory>`.
- TypeScript types under `<generated types directory>` are generated from
  `<crate>` by `<command>`. Never hand-edit them.
- Boundary types send 64-bit integers, decimals, and dates as `<form>`.

## Product

<Where user-facing code lives and which shared UI library to check first.
Delete this section if the repository has no product UI.>

- Screens live in `<path>`. Check `<shared UI library>` first, then
  `<app components path>`, before you create a component.

## Review focus

<Areas the implementation review must pay particular attention to in the
changed code, beyond the generic focus list in the `implementation-review`
skill.>

- <Example: app independence, generated-output safety, server and watcher
  lifecycle, protocol alignment.>

## Status

- <Example: "This project is not in production. Breaking changes are
  acceptable when they improve correctness, architecture, or product
  quality.">
