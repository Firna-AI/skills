# Skill length check allows files past the split threshold

- **Severity:** Low. **Effort:** Small. **Confidence:** High. **Harder later:** No.
- **Kind:** Needs decision.
- **Added:** 2026-12-02, from the branch `calummoore/implementation-after-decisions-azqd`, review finding 3. The branch moved the scales of the `decisions-and-findings` skill into a reference file. This is the wider fix of that finding, and it is blocked.
- **Location:** `scripts/check.sh:30-32`, the line limits of a `SKILL.md`. `AGENTS.md` (the repository rules, "`scripts/check.sh` fails when a `SKILL.md` has more than 500 lines"). `skills/writing-skills/SKILL.md`, the section "The SKILL.md file".
- **Reason:** A stricter check is a new gate, and the always-on rules say that a new gate needs the user's approval.

- **Terms:**
  - **Split threshold:** the always-on rule in `global/AGENTS.md`, section "Working": "Keep files short. Target about 200 lines and split a file that passes 300."
  - **Repository check:** `scripts/check.sh`, step 1 of the CI gate of this repository.
- **Background:** The repository check warns when a `SKILL.md` has more than 200 lines and fails above 500 lines. Nothing fails between 301 and 500 lines. On 2026-12-02, five skills warned: `decisions-and-findings`, `delegating`, `documentation`, `finish-work`, and `plans`. Only agents and reviews enforce the split threshold.
- **Problem:** The `decisions-and-findings` skill passed 300 lines again on this branch: 299 lines on `main`, 303 lines after four new lines. A review found it. The warning above 200 lines fires on every run for five skills, so agents do not act on it.
- **Impact if no action:** A skill can grow past 300 lines and merge when no review sees the count. Every load of the skill then costs more context.
- **Root question:** How does a `SKILL.md` stay under the split threshold without a review that counts its lines?
- **Options:**
  - **A.** Change nothing. Reviews and agents keep the threshold, as on this branch. Effort: Small.
  - **B.** Make the repository check fail when a `SKILL.md` has more than 300 lines. Keep the warning above 200 lines. Update the limit in the repository `AGENTS.md` and in the `writing-skills` skill in the same change. On 2026-12-02 no skill has more than 300 lines, so the check passes at once. Effort: Small.
- **Left out:** A higher threshold for a `SKILL.md`, because the `writing-skills` skill sets a target of 150 lines. A new warning at 300 lines, because the warning above 200 lines already fires for five skills and did not stop this branch. These are the only distinct approaches: the check fails, warns, or stays as it is.
- **Wider fix:** B. It catches each skill that passes 300 lines, whatever section grows.
- **Previous examples:**
  - Commit `1c0f025` moved a section out of `decisions-and-findings` when the file passed 300 lines.
  - Commits `6d16923` and `af2a9c3` left the same file at exactly 300 lines.
  - The branch `calummoore/implementation-after-decisions-azqd` brought it to 303 lines, then moved the scales into `references/scales.md`.
- **Recommendation:** B. It turns a rule that reviews catch late into a check that fails at once.
- **Action:** ask the user, because B adds a stricter check, and a new gate needs the user's approval.
