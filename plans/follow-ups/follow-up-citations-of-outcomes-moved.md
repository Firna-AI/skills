# Follow-up citations of outcomes.md moved

- **Severity:** Low. **Effort:** Small. **Confidence:** High. **Harder later:** No.
- **Kind:** Outside the scope.
- **Added:** 2026-12-09, from the branch `calummoore/annotated-screenshot-illustration-hm9j`, review round 1: a new problem that the check of the finding about a stale follow-up citation found.
- **Location:**
  - `plans/follow-ups/skill-sentences-longer-than-ste-allows.md`: line 13, the `outcomes.md` entry of the list of long sentences, and line 73, the related item.
  - `plans/follow-ups/mockup-alignment-rule-ignores-mockup-milestone.md`: lines 18, 22, and 34.
- **Reason:** Commit `65edf24` (#127) moved the lines, and the branch that found the problem did not edit `outcomes.md`.

- **Background:** Some follow-up items cite lines of `skills/decisions-and-findings/references/outcomes.md` by number. Commit `65edf24` (#127) added lines to that file and updated no item. The rule in "Keeping an item current" of `skills/plans/references/follow-up-items.md` now says that a change corrects each cited line that it moves.
- **Problem:** On 2026-12-09, these citations were eight lines too low. An example is `outcomes.md:124-126` in `mockup-alignment-rule-ignores-mockup-milestone.md`.
- **Impact if no action:** A later branch reads the wrong lines and must search for the cited text.
- **Root question:** How do the two items point at the right lines of `outcomes.md`?
- **Options:**
  - **A.** Count the cited sentences again at the head, and correct each line number in the two items. Effort: Small.
- **Left out:** Cite by section heading instead of by line. It changes the form that the follow-up template sets, so it needs its own item. Fewer than three approaches are real, because the fix is a count.
- **Wider fix:** None. The rule in "Keeping an item current" now holds the class.
- **Previous examples:** Commit `31c74da` (#125) moved `review-prompt.md` lines that the same item cites.
- **Recommendation:** A. It is the only real fix.
- **Action:** fix after merge, apply A, because the lines moved in another change and this branch did not edit `outcomes.md`.
