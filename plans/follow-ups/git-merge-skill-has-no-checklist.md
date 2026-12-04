# Git-merge skill ends without a checklist

- **Severity:** Low. **Effort:** Small. **Confidence:** High. **Harder later:** No.
- **Kind:** Outside the scope.
- **Added:** 2026-12-03, from the branch `calummoore/skills-merge-step-checks-moved-line-nki6`, pull request #115, review round 1, outside-scope list.
- **Location:** `skills/git-merge/SKILL.md`, the end of the file, after the section "Before the push" at lines 75 to 77.
- **Reason:** The fix adds a section to the `git-merge` skill, and on 2026-12-03 the brief of the branch that found the problem allowed that branch only one sentence in the skill.

- **Terms:**
  - **Checklist:** a `## Checklist` section at the end of a `SKILL.md`, with one `- [ ]` line for each step that the agent must complete.
  - **Procedure skill:** one of the three kinds of skill that `skills/writing-skills/SKILL.md` defines at lines 24 to 33: "steps and a layout that give an output of a fixed shape". The other kinds are discipline and reference.
- **Background:**
  - `skills/writing-skills/SKILL.md` line 86 says: "End a procedure skill with a checklist." Its skeleton, `skills/writing-skills/templates/SKILL.md`, ends with a `## Checklist` section with the placeholder "One line for each step that a procedure skill must complete." Commit `8dfc7be` (#18) added the rule and the skeleton.
  - The `git-merge` skill is older. Commit `f3b7e52` (#1) added it. It gives the steps of a merge in five sections, in the order of the work: "Before integration", "Resolving conflicts", "After each merge commit", "Justifying decisions", and "Before the push".
  - The same skill also holds a discipline rule: do not delete or override functionality on `origin/main` without the user's approval. The `writing-skills` skill names the deletion audit as an example of a discipline skill.
  - 8 of the 21 skills end with a `## Checklist` section: `agents-setup`, `brainstorming`, `delegating`, `findings`, `finish-work`, `models`, `testing`, and `writing-skills`. The other 13 have none: `agents-md`, `databases`, `decisions-and-findings`, `documentation`, `git-commit`, `git-merge`, `implementation-review`, `mockups`, `plans`, `product-ui`, `rust`, `shared-types`, and `typescript`.
- **Problem:** The `git-merge` skill gives ordered steps for each merge, but it has no checklist at its end. `grep -c '^## Checklist' skills/git-merge/SKILL.md` prints 0. An agent that ends a merge has no short list to confirm each step before the push.
- **Impact if no action:** An agent can push a merge after it skips a step, for example the check of the branch's own lines that name files in the first-parent diff. Nothing at the end of the skill shows the gap.
- **Root question:** How does an agent confirm, before it pushes a merge, that it did each step of the `git-merge` skill?
- **Options:**
  - **A.** Change nothing. Read `git-merge` as a discipline skill, so the checklist rule does not apply. Its sections already follow the order of the work. Effort: Small.
  - **B.** Add a `## Checklist` section at the end of `skills/git-merge/SKILL.md`, with one `- [ ]` line for each step of the skill, in this order:
    - the fetch, the source tip captured before the merge, and the audit of the additions of `origin/main`, or of the primary branch, at lines 14 to 32
    - the conflict resolution by the `merge-conflict resolver` action of the `models` skill, or its delegation, at lines 36 to 41
    - the conflicts resolved path by path, and one branch merged at a time, at lines 42 to 44
    - the merge audit with `scripts/audit-merge.sh` of the skill directly after each merge commit, and the review of each listed path, at lines 49 to 58
    - lost content restored with `git commit --amend` before the push, and the merge reviewed again, at lines 60 to 63
    - the check of the branch's changed lines in `docs/`, `plans/`, or a `README.md` that name files in the first-parent diff, at lines 65 and 66
    - the worktree verified before the merge is called complete, at line 45
    - the justification of each intentional decision, with the paths that it affects, in the pull request description, at lines 70 to 73
    - the deletion audit and the other checks of the `git-commit` skill before the push, at line 77

    Effort: Small.
  - **C.** Do B. Also add a checklist to each other skill of the 13 whose steps the agent must complete, for example `git-commit`, `implementation-review`, and `plans`. Each skill first needs a call on its kind. Effort: Medium.
  - **D.** Add a warning to `scripts/check.sh` for a `SKILL.md` without a `## Checklist` section. A reference skill needs no checklist, so the check needs a list of exceptions. A new lint needs the user's approval. Effort: Medium.
- **Left out:** A checklist in a file under `references/`. It fails the goal, because the rule asks the skill to end with the checklist, and the agent reads `SKILL.md` at the moment of the merge.
- **Wider fix:** None. The rule at `skills/writing-skills/SKILL.md` line 86 and the skeleton template already give each new skill a checklist. C applies the rule to the older skills. D would detect the class, but a new lint needs the user.
- **Previous examples:** None found. Each of the 8 skills with a checklist got it in the commit that created the skill, for example `testing` in commit `7680c89` (#48) and `findings` in commit `bb75881` (#73).
- **Related:**
  - `plans/follow-ups/skill-sentences-longer-than-ste-allows.md`: the same file. That item splits the sentence of 28 words at `skills/git-merge/SKILL.md` lines 71 to 73. A branch that adds the checklist can split that sentence too.
  - `plans/follow-ups/closed-item-place-beside-open-items.md`: the same file under option C only. That item edits `skills/decisions-and-findings/SKILL.md`, and option C can add a checklist to the same file. A checklist there must cover the text after that item's change.
  - `plans/follow-ups/mockups-skill-names-only-two-product-ui-rules.md`: the same file under option C only. That item edits `skills/mockups/SKILL.md`, and option C can add a checklist to the same file. A checklist there must cover the text after that item's change.
- **Recommendation:** B. It gives the `git-merge` skill the checklist that the rule asks for, at the smallest cost. C does the same for the other skills, but each needs a call on its kind.
- **Action:** fix after merge, apply B, because the checklist only restates the steps of the skill and adds no rule.
