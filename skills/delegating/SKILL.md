---
name: delegating
description: Use when you work on a plan, before you delegate a task, create a Conductor workspace, session, or routine, start a subagent or a reviewer, or write a delegation prompt, when you decide whether to split work across workspaces, when you have independent tasks, such as failing tests or bugs in separate files, when a model blocks or rejects a request, when a delegated branch comes back, when agents would edit the same files, and when an open finding could block the next milestone.
---

# Delegating

A subagent is an agent with a fresh context that you start for one task
in your own session. A workspace agent works on its own machine and its
own branch. The orchestrator starts it for one work item. The
orchestrator is the session that owns the plan and the primary branch.
Neither agent sees your session. You give each the exact context that it
needs, and it returns a report.

## Independence test

Start agents in parallel only when all of these hold:

- You know the fault or the question in each task. Exploratory debugging
  is not a task yet.
- Each task is clear without the context of the other tasks.
- No task needs the result of another task.
- The tasks change different files and share no port, database, fixture,
  or build output. No test runs beside the gate.
- No task needs a view of the whole system.

When one condition fails, do not split the work. Investigate the tasks
together, or run the agents one after the other. Related failures often
share one root cause. Fix that cause first, then split what remains. A
small change in an area that another agent edits stays with you.

A shared piece is new code that two or more work items need, such as a
base control or a calculation. Do not start those work items in parallel
until the shared piece is on the primary branch. A branch does not see
what a parallel branch adds, so each branch builds its own copy. Build
the shared piece first, then start the work items that use it.

## The prompt

Each prompt has the fields Scope, Goal, Context, Steps, Constraints, and
Output. The templates are
[templates/subagent-prompt.md](templates/subagent-prompt.md) and
[templates/workspace-prompt.md](templates/workspace-prompt.md).

- **Scope:** the one domain. Name the files, the tests, or the question.
- **Goal:** the result that counts as done.
- **Context:** everything that the agent needs, pasted in. Give the
  errors, the test names, the paths, the commands from `AGENTS.md`, and
  the skills to read. Point to the plan, and give its decisions and what
  the earlier milestones established. Keep logs out of the plan, because
  a delegated agent reads the whole plan on every turn.
- **Steps:** the procedure, with the agent's own checks and TODO ticks.
- **Constraints:** the files that it may change, and what it must not
  do. Examples: change files outside the scope, merge `main`, increase a
  timeout, delete a test, or start the next item. A read-only agent,
  such as a reviewer, gets "change nothing".
- **Output:** the report to return. Ask for the result or the root
  cause, the files changed, and the checks with their results. Ask who
  decided what, and the open questions.

## Routes and blocks

Name an action, never a model. The `models` skill gives the agent, the
model, and the effort of each action. Work that becomes an implementation
or a pull request gets its own workspace. Its first session runs the
`default orchestrator` action. That session runs every other action of the
work inside the workspace, as a subagent or a session. The implementors of
its milestones, a review, and a brainstorm are such actions.

A subagent runs the models of your own agent only. An action of another
agent runs as a session. A session shares your working tree, so treat it
as a subagent. Split work into a second workspace only for parallel
work. [references/conductor.md](references/conductor.md) gives
the command of each route.

A block is a refusal, or a rejection that stays after one retry.
Examples: a usage limit, an input limit, or a missing or revoked
credential. A model id that the model list of your app does not give is
not a block. The `models` skill says which model to use.

When an action's model blocks a request, do not stop the work, and do
not wait for the user. Send the same request at once to the closest
model, at the same effort. The `models` skill says which model is
closest. When that model blocks too, use the next closest. Ask the user
only when every listed model blocks. The next request of the action
tries the action's model first again. In the final report, give each
switch: the action, the blocked model, the refusal text verbatim, and
the model that ran the step.

A blocked item stays in its workspace. Its next delegate gets the
prompt and the diff so far. Do not rewrite the request to hide what it
does, and do not skip the step.

| The record says | The answer |
| --- | --- |
| "Codex rejected the generated review prompt [...] so no review findings were emitted." | Run the review on the closest model now. A missing review is not a result. |
| "retry this task when reviewer capacity resets." | Run the review on the closest model now. Do not wait for the reset. |
| "the cloud Codex CLI is unauthenticated (HTTP 401), so no review findings were produced." | Run the review on the closest model now, and report the error text. The review is the step. The tool is not. |

## Subagents in one session

1. Group the work into domains. A domain is one test file, one
   subsystem, one bug, or one research question.
2. Write one prompt for each domain.
3. Start every subagent in the same response, so that they run in
   parallel. One call per response runs them one after the other.
4. Wait for every subagent. Do not integrate partial results.
5. Read each report and save it under `.context/<plan-name>/`. Check
   whether two agents changed the same code. Run the checks from the
   `finish-work` skill on the combined result. Only the complete gate
   proves the combined work. Spot check the changes, because agents make
   systematic errors, for example a longer timeout that hides a race.
6. Commit with the `git-commit` skill. In the final report, say what
   each agent did. Say which findings you re-checked in the code, and
   which rest on the agent's evidence.

Subagents share your working tree unless the tool gives each its own
worktree. Keep the scopes disjoint, or two subagents that edit one file
overwrite each other. In the shared tree only you commit.

In its own worktree a subagent commits on its branch with the
`git-commit` skill and does not push. Commit your own changes first. A
worktree holds only committed content. Integrate the branch with the
`git-merge` skill. Then remove the worktree. Delete its branch.

## Workspaces across machines

A milestone starts when each milestone on its `Depends on:` line has
merged. Milestones that start together each get their own workspace. A
milestone that starts alone runs in the orchestrator's workspace.

[references/workspaces.md](references/workspaces.md) gives the procedure.
One real example: milestones 6a, 7, and 7a of a plan ran in parallel
Codex and Claude sessions. One combined gate verified them.

- The primary branch is the branch of the plan. Every workspace branch
  starts from it and merges from it, never from `main`. Only the primary
  branch merges `main`. Its pull request into `main` is the completion
  boundary from the `plans` skill. That pull request deletes the plan,
  as that skill says. After that merge, delete the primary branch and
  archive its workspace.
- A work item is a milestone, or a group of TODOs in one milestone that
  touches its own files.
- The orchestrator plans, writes the prompts, delegates, and checks. It
  does not implement. A correction of a few lines found while you check
  is fine. Anything larger goes back to the delegate.
- The plan file is the one shared file. A workspace adds `Branch:` and
  its branch name to the TODO lines that it owns, and it ticks only those
  lines. Resolve a plan conflict path by path with the `git-merge` skill.
- Keep the ledger, the prompts, and the reports under
  `.context/<plan-name>/`, as the workspace reference says.
- The workspace agent commits with the `git-commit` skill, pushes its
  branch, and opens a pull request into the primary branch. It never
  merges. When its push fails for a missing credential, it reports the
  commit and stops.

### Check, merge, and continue

1. When a workspace reports, run the `implementation-review` skill on
   its branch against the primary branch, in that workspace. A large
   diff can split by area, with one `first-pass review agent` for each
   area. Then read the diff yourself and re-run the checks. Confirm
   every ticked TODO and the push, and run the deletion audit from the
   `git-commit` skill. Never accept the report alone.
2. When its review is done, merge the branch into the primary branch with
   the `git-merge` skill. Run the complete gate from `AGENTS.md` on the
   merged tree, then push. With a pull request that is already open and
   whose CI runs the gate, let CI run it, as the `finish-work` skill
   says. Wait for its pass. Never open a pull request to make CI run
   the gate. Each workspace ran the gate on its own tree only. The
   combined gate proves the milestone. Then start the milestones that
   depend on it.

   | The record says | The answer |
   | --- | --- |
   | "[...] passed in all ten phases on the tree before the last two merges. [...] The commits after that run change only Markdown." | The gate proves the tree that it ran on. Run it on the merged tree, or name the CI run that did. |

3. Send the `fix now` findings back to the same workspace session as one
   fix request. Give the numbers, the option of each, and "do not start
   the next item". The `implementation-review` skill allows two fix
   rounds. Merge each round as in step 2. After the last merge, close the
   workspace as the workspace reference says. Do the same for a workspace
   that the user agrees to abandon.
4. Merge `main` into the primary branch before each delegation batch,
   before each branch merge, and before the final pull request.
5. A merge into a branch other than `main` never waits for an open item,
   for example the merge of a workspace branch into the primary branch.
   The `finish-work` skill says which items hold the merge into `main`.
   Record each finding that the fix rounds leave open as a follow-up
   item, as the `plans` skill says. Fix it after the user answers, on a
   route from "Routes and blocks". A branch that waits diverges. Its
   conflicts grow.
6. Start each dependent milestone at the first merge of the milestones
   that it depends on. Do not wait for their fix rounds or for the
   answers to open items. Build it on the code as it is now. Only these
   cases wait:
   - A `fix now` finding changes an interface that the dependent
     milestone uses, such as an API, a type, a schema, or a message.
     Start that milestone after the fix round merges.
   - Work that applies an option of an open item waits for the user's
     answer. Do not apply an option as an interim step.
   - Work that changes what an open item affects waits for the user's
     answer.
   - A milestone that depends on the first mockup milestone waits for
     the user's approval at the design gate of the `mockups` skill.
   In the prompt of the dependent milestone, list under Constraints each
   open item and each running fix that the work builds on, with what it
   affects.
7. Ask the user at once for an urgent decision. Do not keep it for the
   next batch boundary. Urgent decisions are:
   - a deletion against `origin/main`,
   - a requirement change in a protocol doc,
   - an irreversible or outward-facing action,
   - a High finding with `Action: ask the user`,
   - a choice where any assumption wastes the work.
   A finding with `Action: decide after merge` is not a decision of this
   branch. It goes into a follow-up item, not into a message.
   Send the other decisions in one numbered message at the next batch
   boundary, in the layout of the `decisions-and-findings` skill.
   Continue the independent work meanwhile. An unanswered decision stays
   open. Silence is not approval, so apply none of its options. The
   `decisions-and-findings` skill says which findings you fix without
   the user.

## Checklist

- [ ] Every parallel task passed the independence test.
- [ ] Every prompt has the six fields, from Scope to Output.
- [ ] Each workspace branch starts and merges from the primary branch.
- [ ] Delegates ran their actions. A blocked step ran on the closest
      model, and the final report names the switch.
- [ ] You ran the combined gate and closed each merged workspace.
- [ ] The ledger and the reports are under `.context/`, not in the plan.
- [ ] Open items held no merge into a branch other than `main`. Each
      dependent milestone started at the first merge of its dependencies,
      unless a `fix now` finding changed an interface that it uses, or it
      waited for the design gate. Its
      prompt lists the open items and the running fixes under Constraints.
