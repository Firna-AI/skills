---
name: models
description: Use before you delegate work, start a subagent or a reviewer, or choose an agent, a model, or an effort, and when a skill, a plan, or a message names an action such as brainstorming, orchestrator, implementor, or review agent.
---

# Models

One table defines the agent, the model, and the effort of each action. A
skill, a plan, or a message names the action, for example "the
`brainstorming` action" or "the `non-ui implementor` action". It never
names a model id. When a model changes, this table changes and nothing
else does. The `delegating` skill says where and how each action runs.

## Actions

| Action | Agent | Model | Effort | Use |
| --- | --- | --- | --- | --- |
| `brainstorming` | claude | `opus-5-5-1m` | `max` | Goal reviews, design options, and candidate changes before a plan exists. |
| `default orchestrator` | claude | `opus-5-5-1m` | `max` | The session that manages a workspace. It plans, delegates the milestones, checks the delegated work, and reports. |
| `non-ui implementor` | codex | `gpt-6.2-sol`, backup `opus-5-5-1m` | `max` | Code that is not UI: backend, scripts, tests, and tooling. |
| `ui implementor` | claude | `opus-5-5-1m` | `high` | Screens, components, styles, and mockups. |
| `docs implementor` | claude | `opus-5-5-1m` | `high` | Internal docs, for the team: protocol docs, architecture docs, READMEs, and plans. |
| `external docs implementor` | claude | `opus-5-5-1m` | `high` | External docs, for readers outside the team: user guides, API guides, help articles, and release notes. |
| `merge-conflict resolver` | claude | `opus-5-5-1m` | `high` | The conflict resolution of a merge or a rebase, path by path, as the `git-merge` skill says. |
| `first-pass review agent` | codex | `gpt-6.2-sol`, backup `opus-5-5-1m` | `max` | The implementation review and plan reviews. |
| `second-pass review agent` | claude | `opus-5-5-1m` | `max` | The finding checks of a review, the options check of plan decisions, and investigations of a decision or a finding. |

Run each action at the effort of its row. Take each model id from the model
list of your app, for example `conductor model` or
`conductive models list`. An app can name a model a little differently
from this table, for example `claude-opus-5-5` for `opus-5-5-1m`. Then
use the listed model with the closest name. A close name has the same
family, release, and tier, such as `claude`, `5-5`, and `opus`. Only a
vendor prefix, a context-size suffix, or a separator can differ. The
label in the list can confirm the release. `opus-5-4` is not a close
name for `opus-5-5-1m`, because it is another release. When no listed
model has a close name, the table is stale. Tell the user. Then use the
backup model of the row, when the row names one. Otherwise use the
nearest model that the list gives.

## Blocked models

When the model of an action blocks a request, the `delegating` skill
sends the request to the closest model. When the row of the action
names a backup model, the backup model is the closest model. When the
row names none, or the backup model blocks too, the closest model is the
first listed model in this order that does not block:

1. The same family and tier at another release, the newest first, such
   as `opus-5-4` for `opus-5-5-1m`.
2. Another tier of the same family and release, such as `sonnet-5-5`
   for `opus-5-5-1m`.
3. The newest model of another agent in the model list, such as
   `gpt-6.2-sol` for `opus-5-5-1m`.

Keep the effort of the action.

The user can override an action for one task in a message. Nothing else
overrides the table, except a block for one request.

## Checklist

- [ ] The delegation names an action from the table, not a model id.
- [ ] A blocked request went to the closest model, not to the user.
- [ ] The command or the Agent tool call passes the agent, the model, and
      the effort of that action.
