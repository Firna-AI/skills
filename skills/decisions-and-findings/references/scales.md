# Scales

The grades of an item: severity, likelihood, category, and effort. The
item layout of the `decisions-and-findings` skill uses them.

- Severity. The harm when the problem happens, not how often it happens.
  Harm to the users of the product weighs more than harm to the people
  and agents who build it. Both count. High: wrong output, lost data, a
  security problem, or blocked work. Medium: a visible defect, a spec gap
  with a workaround, or a flaky test or check in the gate. Low: wording,
  style, or a defect that costs little.
- Likelihood. How often real use meets a product bug. Give it for a
  product bug only. Common: normal use meets it, also when only now and
  then. Rare: normal use does not meet it. Only an unusual input, timing,
  platform, or setup does. A problem that an attacker can cause is a
  security problem, not a rare product bug.
- Category. Product bug, security, docs or spec, mockup, repository rule,
  test, performance, code structure, dead code, UX wording, or process.
- Effort. The grade of one option, not of the problem. It is your own
  estimate of the time that the whole job of the option takes, for the
  agent and the user together. The whole job is finding the cause, the
  change, its tests, and the review. Small: under an hour. Medium: up to
  a day. Large: longer. Use the expected change as one input: its files,
  its lines, and its kind. A new dependency, a migration, a backend and
  frontend change, a new mockup, or a new protocol section often takes
  longer. Also weigh the work that the change does not show, such as an
  unknown cause or a new test harness. No single input sets the grade. A
  typical review fix with its test is Small. The effort of an item is the
  grade of its recommended option.
