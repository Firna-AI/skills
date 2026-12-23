# Outcomes

Every item ends with an outcome. The outcome says when the item needs
action, and whether the user or the agent acts. Find it in this order:

1. Choose the option to recommend. For a finding, "The option to apply"
   below says which one.
2. Decide when the item needs action: now, in this branch, or after the
   merge. The section "Now or after merge" says how.
3. Apply the decision test. It says whether the user must choose.

| | The agent acts | The user decides |
| --- | --- | --- |
| Now | `fix now` | `ask the user` |
| After the merge | `fix after merge` | `decide after merge` |

Only an item with `ask the user` goes to the user during the branch. An
item that waits until after the merge gets a follow-up item. It never
interrupts the user, whatever its options change. The user decides a
`decide after merge` item when a later branch takes its follow-up item.

These rules apply in the same way to every item: a finding or a question,
from design, implementation, or a review. The working agent pastes this
file into the prompt of a fresh reviewer, as the `implementation-review`
skill says.

## Now or after merge

An item needs action now, before the merge into `main`, when one of these
holds:

- The severity is High.
- Work of this branch waits for the answer or the fix. Examples are a
  plan TODO, the root question of a brainstorm, and the fix of another
  item that needs action now.
- The fix gets much harder after the merge. Examples are a migration, a
  stored data format, or a public API or message that the diff adds.
- The problem breaks a gate or a test, or the diff adds or changes a
  flaky test.
- A doc contradicts the changed code, and the difference is not pending
  behaviour.
- The diff adds behaviour at a boundary that no requirement covers.
- The user asked to decide the item now.

A product bug with the likelihood Rare needs action now only when its
severity is High or its fix gets much harder after the merge. Its fix adds
code for a case that seldom happens, and the re-review reads that code
too. The `decisions-and-findings` skill gives the likelihood scale.

For an item that needs action now, apply the decision test. When it
holds, the outcome is `ask the user`. Otherwise, it is `fix now`.

When none of these holds, the item can wait. Apply the decision test. When
it holds, the outcome is `decide after merge`. Record a follow-up item,
and do not ask the user. Otherwise, the agent fixes the item. The section
"When the agent fixes" says whether it fixes it now or after the merge. A
question that can wait and fails the test is a design call.

## The decision test

Apply this test to each finding and each question that you raise. Look at
the recommended option. The user must choose only when one of these
conditions holds:

- The recommended option changes an explicit user choice, and no later
  answer of the user covers the change. An explicit user choice is one
  of these:
  - content on `origin/main`, such as a requirement in a protocol doc,
    because the user merged it,
  - the user's answer to an item, such as a decision, a finding, or the
    root question of a brainstorm.

  A design call that an agent made on the branch is not an explicit user
  choice. Replace it when a better choice passes this test.
- The recommended option adds behaviour at a boundary that no
  requirement covers.
- The recommended option is blocked. The section "Blocked options" gives
  the list.
- Two or more options have real trade-offs, and no option is clearly best.
  This also holds when the options of two items conflict and no rule settles
  which one wins. It holds when a fix depends on the answer to an open item,
  because no option is clearly best before the answer.
- The user asked you to bring this choice to them.

A detail that an existing requirement settles is not a gap, also when the
requirement does not spell the detail out. An option that drops the
requirement does not make the item a decision when you do not recommend
that option.

A behaviour at the boundary that a change adds and no requirement covers
is a spec gap. Report it as one finding. When the diff adds the behaviour,
the finding gets `ask the user`, because the user reviews each new
requirement before it reaches `main`.

When no condition holds, apply the recommended option without the user:

- A finding gets `fix now` or `fix after merge`. The fix rule says which
  one, and when to split the finding.
- A question is a design call. Record the call, its reason, and the
  date in the plan, in the design of the change. When the change has no
  plan, record it in the commit or the pull request description. Do not
  ask the user. Give each design call one line in the final report.

Three signs that an item fails the test:

- The recommendation says that the option costs nothing.
- The severity is Low, and the impact is only that the work waits for the
  answer.
- The **Action** reason says only that the item is a decision.

## Legal pages

A legal page is a published page such as the Terms, the Privacy Policy, or
the Security page. It reports what the product does. The user already
chose that behaviour, so the text that reports it is not a second choice.
Update the legal pages as needed, without a question:

- Read every legal page when a change affects what the pages state, such
  as a provider, a sign-in method, or stored data. Do the same when you
  correct a missing or wrong statement on one page. Update each page that
  is false or incomplete, in the same branch.
- Choose the words yourself. State only what the product does. Prefer
  words that stay true when a provider or a sign-in method comes or goes.
- Set the effective date as the repository's rule says. Without such a
  rule, give the merge day to each page whose text changes. Leave the
  date of the other pages. While the merge day is not known, write the
  current day. Correct it at each later push and before you merge.
- Update each copy of the text and the date, and the protocol doc that
  lists what the pages state.

This section is the user's approval of the text, the date, and the
matching lines of the protocol doc. It applies also when a skill, a doc,
a plan, or a follow-up item says that they need approval. No condition of
the decision test holds for such an update, and the update is not a
blocked option.

Give each changed page one line under **Changed** in the final report: the
page and what it now says. When a page promises a notice of a material
change, that line also says whether the change is material. Do not send a
notice without the user.

A legal page needs the user in two cases only:

- The update adds, drops, or weakens a commitment, and no user decision
  covers it. Examples are a price, a refund, a limit of liability, the
  governing law, the rights to a user's content, and a promise of notice.
  An existing commitment that now also covers a new provider or sign-in
  method is not such a change.
- The text needs a fact that no code, doc, or public source gives. Ask for
  the fact, not for approval of the text.

## Blocked options

An option is blocked when:

- It changes a requirement in a protocol doc without a recorded user
  decision, adds a requirement for new behaviour at the boundary, or
  decides which side of a mockup and product mismatch is right.
- It changes user-visible behaviour beyond what the contract says.
- It adds a new build error, rejection, gate, lint, or stricter validation.
  This holds for a wider fix too, whatever its effort. The always-on rules
  reserve that choice for the user.
- It adds a test for the class: a test that catches every case of a
  defect class. A property test that the review proposes as a wider fix
  is one. The regression test for the defect itself is not blocked.
- It deletes or overrides functionality on `origin/main`. Functionality
  is everything on `origin/main` that is not dead code under the
  predicate in the `git-commit` skill. It includes live code, its tests,
  an API, a doc, a mockup, a plan, a migration, and schema. A deletion of
  dead code is not blocked. The plan of the change and a follow-up item
  that the change fixes are not functionality. A fix of a defect does not
  override functionality. A defect is behaviour that no requirement,
  decision, or mockup chose, such as a garbled line or a crash. The fix
  can change that behaviour on `origin/main`, in every place that has
  the same defect. Example: a fix that stops secret redaction from
  garbling the fixed words of the error lines of all commands is not
  blocked.
- It deletes, skips, or weakens a test of live code or a gate, or raises
  a time limit. A removal under the removal rule of the `testing` skill
  is not blocked.
- It needs credentials or infrastructure.

## The fix rule

The sections below are the fix rule. The agent that reports a finding
proposes its outcome: the reviewer, or the agent that builds the change. The
working agent makes the final call, because it knows the purpose of the
branch. When the working agent changes the proposed outcome, it gives one
sentence of reason.

In the outcome rules, the merge is the merge into `main`. A workspace
branch that targets a primary branch, as the `delegating` skill
describes, merges into that branch first. That merge waits for no
finding.

### The Action line

Each finding ends with one `Action` line:

- `Action: fix now, apply <letter>`. The agent applies the option in this
  branch, before the merge into `main`.
- `Action: fix after merge, apply <letter>, because <reason>`. The agent
  records a follow-up item. A later branch applies the option without the
  user.
- `Action: ask the user, because <reason>`. The finding needs action now
  and waits for the user. The agent records a follow-up item so that the
  finding is not lost.
- `Action: decide after merge, because <reason>`. The finding can wait,
  and the user must choose. The agent records a follow-up item with the
  kind Needs decision. It does not ask the user now. A later branch asks
  the user before it applies an option.
- `Action: fix now, apply <letter>, and fix after merge, apply <letter>,
  because <reason>`. The agent splits the finding. It applies the direct
  fix now and records the wider fix as a follow-up item. The section
  "Split a finding" says when.

The reason of `ask the user` says in plain words which condition of "Now
or after merge" holds and which condition of the decision test holds,
with the evidence. The reason of `decide after merge` says which
condition of the decision test holds. Neither cites a condition by a
number. Example: "ask the user, because the diff adds this message, and
no option is clearly best until a reproduction names the source."

### Rules for some kinds of finding

These rules apply the decision test and the fix to some kinds of finding.
A kind that is not in this list has no rule of its own.

- Docs or spec drift: a doc that contradicts the changed code. A doc that
  states pending behaviour, as the `documentation` skill defines it, is
  not drift. Change the side that is wrong. A protocol doc is not right
  by default. The wider fix for the class, the `documentation` skill, is
  already in force. Propose no other wider fix. The doc side changes
  without the user only in these cases:
  - The diff changes behaviour that a requirement states, and the plan
    records the user's decision for that change. The doc update is the
    named option. Without a recorded decision, the finding waits for the
    user, because the user decides which side is right.
  - The doc names source files, functions, or internal mechanics, or it
    records history. The fix moves that content to its home: the crate
    README for entry points, the plan for history, and the code for
    mechanics. The move is the named option.
- Legal pages: the section "Legal pages" above decides, not the rules for
  docs drift and UX wording.
- Flaky tests that the diff adds or changes, under the flaky-test rule of
  the `testing` skill.
- Dead code: code that the product never runs, under the predicate in the
  `git-commit` skill. Check each condition with a search, and cite the
  searches in the finding. The option deletes the dead code with the steps
  under "When you delete dead code" in the `git-commit` skill. Code that
  the product runs rarely, such as an error path or a fallback, is
  functionality. When a condition is in doubt, the code is functionality.
- Tests that the removal rule of the `testing` skill covers: a duplicate
  of a named test, a test of removed behaviour, or a test of something
  that never gets a test. The option removes the test with the steps and
  the proof that the rule requires.
- Test findings: a missing test, a weak test, a slow test, or a test in
  the wrong file or group. Give the finding the category test. A fix that
  changes a test removes no assertion and loosens none. A removal follows
  the bullet above.
- Gates: a slow, custom, or low-value gate, lint, or check is not a test
  finding. The `testing` skill says how to fix it.
- UX wording: user-facing text. A copy defect is text that has a typo or
  breaks a rule under `## Copy` in the `product-ui` skill. Give a copy
  defect the category UX wording, not repository rule. A fix keeps the
  meaning when it adds no fact or action and removes no fact or action
  that the end user needs. When no protocol doc states the text, a fix
  that keeps the meaning stays within the contract. The direct fix of a
  copy defect changes only the words that carry the defect. When the
  meaning is in doubt, treat the fix as a change of user-visible behaviour
  beyond the contract. A choice of tone or voice that no copy rule
  settles, or a choice between two correct texts, has no clearly best
  option.

### The option to apply

The letter names the best-ranked option that is not blocked: a structural
wider fix, then a detection wider fix, then the direct fix. A blocked
wider fix does not block the fix. It is not applied in the fix round. The
direct fix is applied when it is not blocked. The agent can still split
the finding and apply the wider fix after the merge.

- Rank wider fixes by how they prevent the class. A structural fix
  removes the wrong case: a helper or an abstraction that every call site
  uses, a default that is right, a marker that shared code honours, or a
  type that cannot hold the wrong value. A detection fix catches the
  wrong case: a test for the class, a lint, or a guard. A structural fix
  needs no guard to maintain and no test for the class. The regression
  test for the bug itself still accompanies the fix, under the testing
  rules.
- Example: a modal focused the first tabbable element, a helper icon
  button, because no autofocus target was given. A guard that requires a
  target is a detection fix. A marker that excludes helper icons from
  autofocus is a structural fix: the case cannot recur, and nothing
  expires.
- A test of something that the `testing` skill says never gets a test,
  such as doc prose or a one-time proof, is not a wider fix.

When the best option on the merits is blocked and is not a wider fix,
recommend that option, so the user must choose. "Now or after merge" says
whether the user chooses now or after the merge.

### When the agent fixes

A finding that needs action now and fails the decision test gets
`fix now`.

A finding that can wait and fails the decision test also gets `fix now`
when the fix is Small and stays in the files that the diff changes. A
follow-up item for such a fix costs more than the fix. This rule is for
fixes that the agent makes without the user only. A small fix does not
make a decision of the user need action now. The effort of a finding is
the grade of its applied or recommended option, under the effort scale
of the `decisions-and-findings` skill.

A product bug with the likelihood Rare that can wait gets
`fix after merge`, also when the fix is Small.

For every other finding that the agent fixes, the agent decides. It
weighs these questions:

- Does the fix serve the purpose of the branch? The plan of the change,
  when it has one, gives the purpose.
- Does the fix reach files or areas outside the diff?
- Do other open branches need the same fix? Then one branch after the
  merge reaches all of them.
- Does the end user meet the problem before a later branch can fix it?

Give each `fix after merge` outcome one sentence of reason. The pull
request description lists each one, so that the user can bring it back
into the branch before the merge.

### Split a finding

When the named option is a wider fix and the direct fix is not blocked,
the agent can split the finding. It applies the direct fix now, and it
records the wider fix as a follow-up item with `fix after merge`. A later
branch applies the wider fix without the user.

The agent decides. It asks the questions of the section above about the
wider fix. A split fits when the wider fix does not serve the purpose of
the branch, reaches files or areas outside the diff, or serves other open
branches too. A Small wider fix that stays in the files of the diff goes in
with the direct fix. Give each split one sentence of reason.
