---
name: mockups
description: Use before you create or change a mockup under docs/mockups, a screen component, a user flow, or a Mokly entry, component, or configuration, when a plan has a mockup milestone or a feature needs a new screen, when a mockup milestone ends, when a question is about what a screen shows, when a page needs more than five screens, when a user flow needs a screen that does not exist, and when generated mockup output looks wrong or is about to be edited or committed.
---

# Mockups

Mockups are part of the spec and stay aligned with the implementation at
all times. The forbidden visual patterns and copy rules in the `product-ui`
skill apply to mockups too.

## Design before implementation

- Any work that needs design implementation updates an existing mockup or
  creates a new one first, before the implementation lands. In a plan, the
  mockup milestone is Milestone 1. It comes before every other milestone,
  also before the documentation milestone. See the `plans` skill.
- Consider where each screen sits in the wider app. Do not build an
  isolated mockup that cannot be reached from another relevant screen,
  flow, or navigation surface. Keep new mockups visually and structurally
  consistent with existing screens.

## Design gate

The design gate is the stop after the first mockup milestone of a plan.
The user reviews the design there before the work that builds it starts.

1. Finish the mockup milestone. Run the mockup check named in `AGENTS.md`,
   and smoke-test the changed pages.
2. Send one message to the user. Give a screenshot of each new or changed
   screen, as the `decisions-and-findings` skill says, and the path of its
   mockup page. List the design calls that the mockups show. Give each
   open design question as an item with its variations.
3. Stop. Do not start a milestone that depends on the mockup milestone
   until the user approves the design. Do the work that does not depend
   on it.
4. When the user asks for changes, add a mockup milestone for them. When
   it is done, ask again.
5. Record the approval and its date in the plan, as a user decision.

Silence is not approval. A later mockup milestone has no design gate. Its
design questions follow the next section.

## Design questions

A design question is a question about what a screen or a user flow shows:
the layout, the content, the controls, or the steps. A variation is one
mockup of one option of a design question.

- When a design question goes to the user under the decision test of the
  `decisions-and-findings` skill, build a variation for each option first.
  Then ask, once all variations exist. Do not ask a design question with
  words only.
- Each variation has the mobile and the web variant, as the next section
  says. Put the variations of one question on one mockup page, one
  labelled section for each option letter.
- In the item, give a screenshot of each variation under its option, and
  the path of the page.
- After the user chooses, keep the chosen variation as the mockup. Delete
  the other variations.
- When the question comes up before the mockup milestone, for example in
  a brainstorm, the mockup milestone builds its variations. The design
  gate asks it.
- When the question comes up after the design gate, add a mockup
  milestone that builds its variations. Then ask.

## Variants and pages

- Every mockup includes two variants: a mobile variant and a web or desktop
  variant.
- A generated screen-spec page renders no more than five screen mockups. If
  a product area needs more states, screens, or flows, split it into linked
  nested sub-pages instead of adding a sixth mockup. User-flow sequence
  pages are exempt because they reuse screens from the owning screen-spec
  pages.
- A non-terminal page (one with child pages) renders one canonical "best
  representation" screen, then lists links to its child sub-pages. Put each
  child page in its own matching directory so that the generated output and
  the page source tree mirror the visible page hierarchy. Pure gallery or
  catalogue index pages are exempt from the canonical-screen requirement.
- Mockup screens contain no implementation hints, engineering notes, or
  explanatory annotations inside the rendered screen area. Put hints below
  the screen or in a separate non-screen section.

## Screen components and user flows

- Each app screen is its own component: one screen, one component, for
  both the mobile and the web variant. Screen components are the reusable
  building blocks that user flows compose. Do not inline a screen's markup
  into a flow.
- A user flow shows a sequence of screens across a scenario, not a single
  standalone screen.
- User flows use only existing screen components, and each screen in a flow
  links back to its original standalone screen mockup. If a flow needs a
  screen that does not exist, first add the screen component to the owning
  screen-spec page so that it renders standalone there, then import it into
  the flow. A user flow is never the original home of a screen.

## Mokly-generated output

- The mockup catalogue is generated from entry modules (`*.mockup.ts` or
  `*.mockup.tsx`) and shared TSX components by the Mokly configuration.
  Definitions and helpers compose TSX components, not large raw HTML
  strings or generated static-tree data.
- Do not hand-edit generated HTML or the generated manifest as a source of
  truth. Update the entry, helper, renderer, or shared component first,
  then regenerate.
- Never commit the generated directory. Commit authored files normally:
  specs, configuration, CSS, and components.
- After changing entries, the renderer, configuration, or styles, rebuild,
  run the mockup check command named in `AGENTS.md`, and visually
  smoke-test the changed pages.
