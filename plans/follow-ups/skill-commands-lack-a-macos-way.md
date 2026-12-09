# Skill commands lack a macOS way

- **Severity:** Low. **Effort:** Small. **Confidence:** Medium. **Harder later:** No.
- **Kind:** Fix after merge.
- **Added:** 2026-12-09, from the branch `calummoore/annotated-screenshot-illustration-hm9j`, review round 1, the wider fix of the finding "The render check names tools a Mac lacks".
- **Location:** `AGENTS.md` and `CLAUDE.md` of this repository, the section `## Review focus`. `skills/writing-skills/SKILL.md`, the section "The SKILL.md file".
- **Reason:** The fix edits the repository rules and the `writing-skills` skill, which the branch that found the problem did not change.

- **Terms:**
  - **Picture rules:** `skills/decisions-and-findings/references/pictures.md`. It says how an agent makes the screenshot or the SVG illustration of a finding.
- **Background:**
  - Skill text names shell commands that an agent runs on the machine of a user. These machines run Linux or macOS.
  - The picture rules first named only `rsvg-convert` and `google-chrome` to render an SVG. A default macOS has neither command. `rsvg-convert` comes from the Homebrew package `librsvg`, and Chrome on macOS installs no `google-chrome` command.
  - The fix named the macOS Chrome program, Quick Look (`qlmanage -t`), and a last step for a machine where no way works. Nobody ran these on a Mac.
  - The `## Review focus` of this repository names macOS only for changes under `scripts/`.
- **Problem:** No rule says that a command in skill text must work on macOS and on Linux. The review of the picture rules found the gap only by chance.
- **Impact if no action:** An agent on a Mac meets a command that does not exist. It skips the step or spends time to find another way.
- **Root question:** How does each command that skill text names work on every machine that runs the skills?
- **Options:**
  - **A.** Run the macOS ways of the picture rules once on a Mac, and correct them. Effort: Small.
  - **B.** Do A. Also add a line to `## Review focus` in `AGENTS.md` and `CLAUDE.md`: a command that skill text names works on macOS and on Linux, or the text names a way for each. Add the same rule to "The SKILL.md file" in the `writing-skills` skill. Effort: Small.
  - **C.** Add a script to the `decisions-and-findings` skill that renders an SVG to PNG on Linux and on macOS. It needs a shell test with fake tools and one run on a Mac. Effort: Medium.
- **Left out:** A check in `scripts/check.sh` that finds commands in skill text. It cannot tell a command from an example, and a new check needs the user.
- **Wider fix:** B. It catches the class for every tool and every skill.
- **Previous examples:** Commit `47be22c` (#128) wrote its script for Bash 3.2 and BSD tools. The `## Review focus` names GNU `timeout` as a tool that macOS lacks.
- **Recommendation:** B. It proves the current text and prevents the class at small cost.
- **Action:** fix after merge, apply B, because it edits the repository rules and the `writing-skills` skill outside the branch that found it.
