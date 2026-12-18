# Follow-up items

A follow-up item records work that waits until after the merge. Each item
is one file under `plans/follow-ups/`, so that parallel branches do not
conflict. [../templates/follow-up.md](../templates/follow-up.md) is the
layout.

## Adding an item

- Add an item for each of these:
  - a finding with `Action: fix after merge`
  - a finding with `Action: ask the user` or `Action: decide after merge`
  - a blocked wider fix of a fixed finding, one item per class
  - a wider fix that the agent split off a fixed finding, one item per
    class
  - a problem that the review lists under `Outside the scope`
  - an unchecked post-merge task of a plan that the change deletes
  - the work and the open decisions of a plan that will not merge, such
    as the plan of a closed workspace
- Name the file after the problem in concise kebab-case, for example
  `plans/follow-ups/cap-retry-loop.md`.
- Before you add an item, search `plans/follow-ups/` for the same problem.
  Update that item instead of adding a second one.
- Commit the item in the branch that finds it, so that it merges with
  that branch. The pull request description lists it.
- An item can build behaviour that a protocol doc states and the code
  lacks. Then give that doc a status line that links the item, as the
  `documentation` skill says.

## Writing an item

An item stands alone. A reader with only the repository and the item can
understand it, decide, and do the work. After the merge, the reader may
not have the plan, the review report, or the findings file.

- Copy every fact that the work needs into the item: the cause, the
  evidence, each decision that the work depends on, and each requirement
  that no protocol doc states. Copy a failure text, a count, or a
  command. Do not point to it.
- Name each protocol rule that the work depends on by the path and the
  heading of its section. Do not copy the rule as the requirement. The
  latest rule is in force, also when the item quotes an older text.
  "Working on an item" says where to read it.
- Do not depend on a plan, a review report, a findings file, a file under
  `.context/`, a pull request, a chat, or another workspace.
- When the source item has a **Screenshot**, give its sentence only.
  Describe in words what the picture showed.
- In the body, do not use a number that only another document explains,
  such as "user item 104", "finding 11", "M14", or "condition 3". Say
  what it stands for. For a decision, give its choice and its date.
- Name the live files of the repository by path: code, docs, and other
  follow-up items. Say what the item needs from each file.
- The **Added** line can name the source and its finding number, as
  history. The body can end with a permalink to the source. The item must
  make sense without them.
- An item holds one root question, or one post-merge task. When the work
  has more than one open question, follow "Work with more than one open
  question" below.
- Write each field of the layout. When the source does not give a field,
  write it from the code and the docs. "Explaining items again" in the
  `decisions-and-findings` skill says how.
- Keep every fact of the source. When a finding check moved a finding
  outside the scope, start from its full text in the findings file, not
  from its one line.
- A flaky test gives its name, its failure text, the rerun outcome, and
  the suspected source.
- When one item covers the problem of another, merge the two items. A
  parent item and its decision items stay apart. When two linked items
  stay apart, give each a **Related** line. Name the other file, and say
  what the link means.
- Start from the template. Fill each slot of the item's kind. Do not drop
  a slot because the source did not give it.

## Checking new items

The writer of an item knows its context, so the writer's own read does
not find a missing fact. Before the commit that adds or rewrites items,
start one fresh read-only check for all of them. The check is a
`second-pass review agent` of the `models` skill. Give it the paths of the
items and this prompt:

> Check each follow-up item at the given paths. You may read the
> repository. Do not modify files. For each item, report:
>
> 1. Each slot of the template `templates/follow-up.md` of the `plans`
>    skill that the item lacks, or that has a letter or a claim with no
>    reason.
> 2. Each fact that the code at the branch head contradicts: a path, a
>    line, a count, a name, or a command. Check each one.
> 3. Each fact that you had to look up outside the item to do the work.
>    A protocol section that the item names by its path and heading does
>    not count. Report each protocol rule that the item gives without the
>    path and the heading of its section.
> 4. Each other follow-up item under `plans/follow-ups/` that shares a
>    cause, a file, or a fix with this item and has no **Related** link.
>
> Give the item path, then one line for each problem. Say "No problems"
> for an item with none.

Fix each problem that the check reports, in the item. Then commit. Save
the report under `.context/`.

## Work with more than one open question

An item holds one root question, as the item layout of the
`decisions-and-findings` skill says. Some work has more than one open
question, for example the open decisions of one plan. Split that work. A
parent item holds the work. A decision item holds one open question of
that work.

- Apply the decision test of the `decisions-and-findings` skill to each
  open question of the work.
- Record each question that fails the test as a design call in the
  parent item. Give its choice, its reason, and its date.
- Write one decision item for each question that passes the test. Give
  it the kind Needs decision and the full layout. Copy into it the facts
  that its question needs.
- The parent item holds the approach, the requirements, the design
  calls, and each answer of the user with its date.
- The **Reason** of the parent item names each open decision item. While
  a decision item is open, the parent item has the kind Needs decision
  and `Action: ask the user`. Its work depends on an open item, so the
  decision test holds.
- The **Related** line of each decision item names the parent item and
  the other decision items of the work. It says that the work waits for
  the answer.
- When one question or no question passes the test, write one item. It
  holds the work, the design calls, and the question that passes.

## The priority score

`scripts/follow-ups.sh` gives each item a priority score from 0 to 10.
The score adds the points of the grades on the first line of the item:

| Grade | Points |
| --- | --- |
| Severity | High 4, Medium 2, Low 0 |
| Likelihood | Rare halves the severity points. Common, or no likelihood, changes nothing. |
| Effort | Small 2, Medium 1, Large 0 |
| Confidence | High 2, Medium 1, Low 0 |
| Harder later | Yes 2, No 0 |

Severity counts most. Each other grade moves an item by one severity
grade at most. Items with the same score list High severity first, then
by path. Do not write the score in the item. The script reads the grades
each time, so the score follows each change of a grade.

The `decisions-and-findings` skill gives the scales of severity,
likelihood, and effort. Grade the other two when you write the item:

- Confidence: how sure you are that the problem is real. For a post-merge
  task, how sure you are that the task is necessary.
  - High: a test, a run, a log, or a read of the code shows the problem.
  - Medium: the code suggests the problem, but nobody reproduced it. For
    example, it needs a timing or an input that nobody ran.
  - Low: a concern that nobody checked at the code.
- Harder later: whether the fix costs more while the item waits.
  - Yes: new use adds work to the fix. Examples are records in a wrong
    stored format, callers of a wrong API or message, copies of a wrong
    pattern, and a release that users adopt.
  - No: the fix costs the same later.

When an item lacks the severity, the effort, or the confidence, the score
uses Medium for it. A missing Harder later counts as No. A grade that is
not on its scale counts as missing. A `?` after the score marks an item
with a missing grade. Add the missing grade when you next edit the item.

## Keeping an item current

An item copies the decisions and the facts that its work needs, so that
it stands alone. A later change can make such a copy wrong.

- A change that replaces a decision also updates each item that names
  that decision. An item names a decision in its **Location** or in its
  body. Make the update in the same change.
- To find these items, search `plans/follow-ups/` for the words of each
  decision that the change replaces: its subject and its old choice.
- In each item that you find, correct each field that the change makes
  wrong. Give the new decision with its choice and its date.
- A change that edits a protocol section does not search the items for
  that section. The reader of an item reads the latest rule, as "Working
  on an item" says.

## Working on an item

- Work on an item only when the user asks for it. The one exception is a
  fix pull request for an unrelated CI failure. That pull request works on
  the item that records the failure, and deletes the item. The
  `finish-work` skill says when a fix pull request starts.
- When the user asks for the next item, or for more than one, take the
  items in the order of `scripts/follow-ups.sh`.
- Before you work on an item or give it to the user, read the latest
  text of each protocol section that the item names or quotes. That text
  is the rule in force. Find it in this order:
  1. Run `git fetch origin main`. When your branch targets a primary
     branch, fetch that branch, and use it in place of `origin/main` in
     the next steps.
  2. When your branch changes the section, read the text of your branch.
     It merges together with the item. Check with
     `git diff origin/main...HEAD -- <path>`.
  3. Otherwise, read the section from `origin/main`, not from the local
     `main`.
- When the section and the item differ, follow the section. Correct each
  field of the item that the difference makes wrong.
- The branch that fixes an item deletes its file. Name the item in the
  commit message.
- The commit that closes an item, by deleting its file, also removes or
  narrows each status line that links the item. The **Done when** field
  of the item names their pages. Search `docs/` and every `README.md` for
  links to the item too. The `documentation` skill defines a status line.
- When the user answers an item that needs a decision, apply the answer in
  a branch, and delete the item in that branch.
- Do not start the work of a parent item while it names an open decision
  item. Give the user its open decision items instead, in one message.
- To apply the answer to a decision item, record the choice and its date
  in the parent item. Delete the decision item in the same branch. After
  the last answer, update the **Reason**, the **Kind**, and the **Action**
  of the parent item.
- When the user drops an item, delete its file. When the user drops a
  parent item, also delete its decision items.

## Listing the items

`scripts/follow-ups.sh` in the `plans` skill lists the open items,
highest priority score first. Each line gives the score out of 10, the
severity, the path, the title, and the kind. Its last line gives the
number of open items. The final report and the reminder after the merge
use that number.
