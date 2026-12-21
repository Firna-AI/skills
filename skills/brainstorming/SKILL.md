---
name: brainstorming
description: Use when the user asks for a feature, new scope, or a change, as in "can we", "could you", "add", or "make", and no message or recorded decision chooses how to build it, when the user asks to brainstorm, discuss, or explore an idea, asks "should we", "how could we", or "what do you think", asks for a plan whose approach is open, or asks for work with an unclear goal.
---

# Brainstorming

A brainstorm finds the approach for an idea, a question, or a change
before a plan exists. It widens to distinct approaches, narrows them,
and gives the user the options to choose from. It ends with an answer,
or with the user's choice of the approach for a change. The `plans`
skill takes over from there.

A brainstorm changes nothing in the repository. Do not edit code, docs,
or plans, and do not commit. Do not build a mockup or a spike. The
mockup milestone of the plan makes the pictures. Keep the notes, the
reports, and the user's answers under `.context/<topic>/`.

A screen question is an item whose options change what a screen or a
user flow shows, as the `mockups` skill says. When its options differ
only in what the screens show, do not ask it in the brainstorm. Record it
with its options. The mockup milestone builds a mockup variation for each
option, and the design gate asks it. When the options also differ in
other work, such as the backend, ask it in the brainstorm as usual.

When the user's message or a recorded decision already chooses the
approach, skip the brainstorm. Go on with the request, and name the
message or the decision that chose the approach. A decision covers the
choice that the user made, not each sentence that describes it.

## 1. Read before you ask

- Read the `README.md`, the protocol docs, the architecture doc, and the
  code of the area.
- Search for earlier work on the same idea: plans, follow-up items, pull
  request descriptions, and review reports under `.context/`. In
  Conductor, also search the names of earlier workspaces, for example
  with `conductor workspace list --include-archived --name <word>`.
- An earlier proposal can hold decisions that are still open. Give them
  again with their recorded numbers and letters, as the
  `decisions-and-findings` skill says.
- Do not ask the user what the repository or the record answers.
- When the user asks for research, or an approach needs an outside
  tool, study how others solve the problem. Give each source.

## 2. Write the root question

- Write the goal as you read it: what the user wants, for whom, and why.
  Mark each guess as a guess.
- Write the root question with step 1 of the options rule in the
  `decisions-and-findings` skill. Do not give each symptom its own local
  options.

## 3. Widen

Run steps 3 and 4 as the `brainstorming` action of the `models` skill.
When your session runs the agent, the model, and the effort of that
action, do the steps yourself. Otherwise, delegate them with the agent,
the model, and the effort of that action, as the `delegating` skill says.
Give the agent the goal, the root question, and the requirements with
their sources. Also give it the earlier work and the paths to read. Tell
it to change nothing. Do not give it your own approaches, so that its
read is not anchored on yours.

- Widen with steps 2 and 3 of the options rule in the
  `decisions-and-findings` skill. A brainstorm always finds at least
  three distinct approaches. The reason for fewer does not apply here.
- Name each assumption that all the approaches share, with its source,
  as the options rule says. Add the approach that drops an assumption
  that is not a requirement.
- For each approach, give what it does, its effort grade, and its cost
  or risk.

## 4. Narrow

- Narrow with step 4 of the options rule in the `decisions-and-findings`
  skill. Give each approach that you leave out one line with its reason.
- Keep each approach that has a real trade-off against the others.
  Recommend one.
- The root question is always an item for the user. Giving the user the
  options is the point of a brainstorm. A root question that is a screen
  question, as defined above, is the one exception. The design gate asks
  it with mockup variations.
- Apply the decision test of the `decisions-and-findings` skill to each
  other open question. A question that passes and that the change needs
  is an item. A question that passes and can wait until after the merge
  gets a follow-up item, as the outcome rules of that skill say. Make
  every other question a design call, and list it.

## 5. Ask the user

Check the report of a delegated step against the code before you use it.
Add the approaches that you found yourself, and narrow them in the same
way. Then write one message with every item, in the layout of the
`decisions-and-findings` skill. Use this message order:

1. One or two sentences: the recommended approach, or the root question.
2. The background, with the goal as you read it and each guess marked.
3. The shared terms.
4. The approaches, one line each. An approach that is an option names
   its letter. Every other approach gives the reason that it lost.
5. The items. The root question is one item, and its options are the
   kept approaches. When the root question is a screen question, give
   no item for it. Say that the design gate asks it. Give the earlier
   work from step 1 under **Previous examples**.
6. The final report. **Changed** says that the repository did not change.
   **Decisions** lists the design calls. Do not ask for approval of the
   plan or the change.

Ask about the goal as an item only when a wrong guess changes the
recommended approach.

## 6. The next round

- Answers can open new questions. Ask them in the next round, all in one
  message.
- Run steps 3 and 4 again when an answer drops the recommended approach
  or adds a new one.
- Silence is not approval. An item without an answer stays open. Do not
  apply any of its options.

## 7. The end

- The brainstorm ends when the user chooses the approach. It also ends
  when the user stops it. When the root question is a screen question,
  it ends after the message of step 5.
- For a question, give the answer and its reasons.
- For a change, write the plan and start the implementation at once, as
  the `plans` skill says. Do not ask for approval of the plan.
- A change without code, such as a docs-only change, can go without a
  plan. Then make the change at once.
- Wait when the user says to wait. When an answer opens a question that
  can change the approach, ask it in the next round first.
- An item that stays open goes into the plan as an open decision. So
  does each screen question, with its options. The milestones that it
  affects wait for the design gate.
- The plan starts from the chosen approach. It records the other
  approaches with their reasons, each decision with its date, and each
  design call.

## Checklist

- [ ] You read the area and searched for earlier work on the same idea.
- [ ] The root question uses the words of the goal, not of the current
      mechanism.
- [ ] Steps 3 and 4 ran as the `brainstorming` action. Its brief held no
      approaches of yours.
- [ ] At least three distinct approaches. Each assumption that all the
      approaches share is named with its source.
- [ ] Each approach that you left out has one line with its reason.
- [ ] The root question is an item for the user, unless it is a screen
      question. One message holds every item, in the
      `decisions-and-findings` layout. Every other question is a design
      call in the final report.
- [ ] Nothing in the repository changed.
- [ ] Each screen question went into the plan with its options, for the
      mockup milestone.
- [ ] The plan or the change started only after the user chose the
      approach, or after the message for a screen root question. No
      message asked for approval of it.
