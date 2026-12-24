---
name: models
description: Use before you delegate work, start a subagent or a reviewer, or choose an agent, a model, or an effort, and when a skill, a plan, or a message names an action such as brainstorming, orchestrator, implementor, or review agent.
---

# Models

One table defines the agent, the model, and the effort of each action. A
skill, a plan, or a message names the action, for example "the
`brainstorming` action" or "the `non-ui implementor` action". It never
names a model id. When an action moves to another model, this table
changes and nothing else does. The table names no release, so a new
release changes nothing here. The `delegating` skill says where and how
each action runs.

## Actions

| Action | Agent | Model | Effort | Use |
| --- | --- | --- | --- | --- |
| `brainstorming` | claude | `latest opus` | `max` | Goal reviews, design options, and candidate changes before a plan exists. |
| `default orchestrator` | claude | `latest opus` | `max` | The session that manages a workspace. It plans, delegates the milestones, checks the delegated work, and reports. |
| `non-ui implementor` | codex | `latest sol`, backup `latest opus` | `max` | Code that is not UI: backend, scripts, tests, and tooling. |
| `ui implementor` | claude | `latest opus` | `high` | Screens, components, styles, and mockups. |
| `docs implementor` | claude | `latest opus` | `high` | Internal docs, for the team: protocol docs, architecture docs, READMEs, and plans. |
| `external docs implementor` | claude | `latest opus` | `high` | External docs, for readers outside the team: user guides, API guides, help articles, and release notes. |
| `merge-conflict resolver` | codex | `latest sol` | `max` | The conflict resolution of a merge or a rebase, path by path, as the `git-merge` skill says. |
| `first-pass review agent` | codex | `latest sol`, backup `latest opus` | `max` | The implementation review and plan reviews. |
| `second-pass review agent` | claude | `latest opus` | `max` | The finding checks of a review, the options check of plan decisions, and investigations of a decision or a finding. |

Run each action at the effort of its row. `latest opus` and `latest sol`
are not model ids. Each one names a tier: `opus` of the `claude` family,
or `sol` of the `gpt` family. Find the model id each time you start an
action:

1. Print the model list of your app, for example with `conductor model`
   or `conductive models list`. Do not take the latest release from
   memory, because your memory can be older than the list.
2. Keep the models of the tier. An app can add a vendor prefix or a
   context-size suffix to the name, for example `claude-opus-<release>`
   or `opus-<release>-1m`. The label in the list can confirm the release.
3. Take the highest release number. Compare it part by part as numbers,
   so `5-10` is later than `5-9`. The order of the list proves nothing.
4. When the list gives that release at more than one context size, take
   the largest.

The Agent tool of Claude Code takes a tier name, such as `opus`, instead
of a model id. In a session on Opus, `opus` gives the release of that
session. When the action needs another release, run it as a session with
the model id from the list.

When the list has no model of the tier, tell the user. Then use the
backup model of the row, when the row names one. Otherwise use the
nearest model that the list gives.

## Blocked models

When the model of an action blocks a request, the `delegating` skill
sends the request to the closest model. When the row of the action
names a backup model, the backup model is the closest model. When the
row names none, or the backup model blocks too, the closest model is the
first listed model in this order that does not block:

1. The same tier at an earlier release, the newest first, such as the
   release before `latest opus`.
2. Another tier of the same family at the release of the action's
   model, such as `sonnet` at the release of `latest opus`.
3. The model that the table names for another agent, such as `latest sol`
   for `latest opus`.
4. Each other model in the list, the highest release first.

Skip a model that already blocked this request. Keep the effort of the
action.

The user can override an action for one task in a message. Nothing else
overrides the table, except a block for one request.

## Checklist

- [ ] The delegation names an action from the table, not a model id.
- [ ] The model id comes from the model list of the app, not from memory.
      It follows the lookup steps, or "Blocked models" after a block.
- [ ] A blocked request went to the closest model, not to the user.
- [ ] The command or the Agent tool call passes the agent, the model, and
      the effort of that action.
