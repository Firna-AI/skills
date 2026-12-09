# A folded pull request was copied by hand

- **Severity:** Low. **Effort:** Small. **Confidence:** Medium. **Harder later:** No.
- **Kind:** Fix after merge.
- **Added:** 2026-12-09, from the branch `calummoore/annotated-screenshot-illustration-hm9j`, review round 1, the wider fix of the finding "The findings checklist lost the PR #108 line".
- **Location:** `skills/git-merge/SKILL.md`. `skills/git-commit/SKILL.md`, the list "Record in the commit or PR description".
- **Reason:** The fix edits the `git-merge` and `git-commit` skills, which the branch that found the problem did not change.

- **Terms:**
  - **Fold:** the user moves the work of one open pull request into another branch, and then closes that pull request.
- **Background:**
  - On 2026-12-09 the user chose to fold pull request #108 into the branch `calummoore/annotated-screenshot-illustration-hm9j`. Pull request #108 made a marked screenshot required for each item that shows on a screen.
  - The agent copied the rules of #108 by hand into the new text. It did not merge the branch of #108.
  - The copy dropped one line of #108: the checklist line of the `findings` skill. The review found the drop, and the fix added the line again.
  - A preview with `git merge-tree` showed that a merge would have kept that line with no conflict.
- **Problem:** No rule says how a branch takes in a folded pull request. A hand copy can drop a line, and no record shows the drop.
- **Impact if no action:** A later fold can lose a rule of the folded pull request, and nobody sees it until a review finds it by chance.
- **Root question:** When a branch takes in a folded pull request, how does each of its lines stay or get a recorded reason?
- **Options:**
  - **A.** Add an entry to the "Record in the commit or PR description" list of the `git-commit` skill: each line of a folded pull request that the change drops, with the reason. Effort: Small.
  - **B.** Add a rule to the `git-merge` skill: merge the branch of a folded pull request with the merge steps. Do not copy its text by hand. Resolve each conflict, run the merge audit, and record each dropped line with its reason. Put a pointer in the list of the `git-commit` skill. Effort: Small.
  - **C.** Do A, but list each hunk of the folded pull request, with the place in the change that carries it or the reason for the drop. Effort: Small.
- **Left out:** A test of the checklist. The `testing` skill gives skills no test.
- **Wider fix:** B. A merge keeps each line by default, and the merge audit shows each line that a resolution drops.
- **Previous examples:** Pull request #108, folded on 2026-12-09.
- **Recommendation:** B. It prevents the drop instead of only recording a drop that the agent saw.
- **Action:** fix after merge, apply B, because it edits the `git-merge` and `git-commit` skills outside the branch that found it.
