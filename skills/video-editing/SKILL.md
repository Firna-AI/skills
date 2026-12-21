---
name: video-editing
description: Use when you edit, render, import, cut, caption, or color grade a video, when you use Palmier Pro or its MCP tools, and when you write a video or image generation prompt, as for a UGC or podcast ad, motion graphics, a multicam edit, or a skill made from a timeline.
---

# Video editing

This skill is for work in the Palmier Pro video editor and with its MCP
tools. The files under `references/` are the official Palmier skills. Read
the file for your task before you start it.

## Media files

Palmier Pro imports a file by its path. When the file is gone, the clip
in the project breaks.

- Never import media from `/tmp` or from another temporary folder. macOS
  deletes a file in `/tmp` about 3 days after its last use. A new cloud
  computer has no session log to make the file again.
- Render each new version into a folder that stays, under
  `~/Documents/Palmier Pro/`. Use one subfolder for each project.
- As an alternative, import the file with bytes. Then Palmier copies the
  file into the project.
- When a render is already under `/tmp`, move it into the folder that
  stays before you import it.
- Do not turn off the macOS cleanup of `/tmp`. It changes a system setting
  for every app and hides the cause.

## Which reference to read

| Task | Read |
| --- | --- |
| Add, restyle, or choose captions or subtitles | [references/caption-templates.md](references/caption-templates.md) |
| Assemble, trim, and lay out UGC footage with b-roll | [references/ugc-editing.md](references/ugc-editing.md) |
| Cut a podcast, an interview, or a panel from several cameras | [references/multi-cam-editing.md](references/multi-cam-editing.md) |
| Color grade, match shots, fix white balance or exposure | [references/color-grading.md](references/color-grading.md) |
| Write a video generation prompt (base craft) | [references/video-prompting.md](references/video-prompting.md) |
| Write a motion prompt for a photoreal, handheld clip | [references/cinematic-motion.md](references/cinematic-motion.md) |
| Make kinetic titles, UI motion, or a product promo | [references/motion-graphics.md](references/motion-graphics.md) |
| Keep one character the same across stills | [references/character-pipeline.md](references/character-pipeline.md) |
| Generate a UGC-style photo | [references/ugc-photo-prompts.md](references/ugc-photo-prompts.md) |
| Generate a UGC-style video clip | [references/ugc-video-prompts.md](references/ugc-video-prompts.md) |
| Build a podcast-style ad | [references/podcast-ad.md](references/podcast-ad.md) |
| Make the reincarnation short across historical eras | [references/timeless-love-story.md](references/timeless-love-story.md) |
| Turn a finished timeline into a reusable skill | [references/create-skill-from-timeline.md](references/create-skill-from-timeline.md) |

A reference names another Palmier skill by its name, for example "hand
off to video-prompting". Read that name as the file of the same name under
`references/`, for example `references/video-prompting.md`.

## Source and license

- Source: the `skills/` folder of `palmier-io/palmier-skills` on GitHub,
  commit `040e82f` of 2026-08-31. Each reference file is a copy of one
  upstream `SKILL.md`.
- License: Apache-2.0. [LICENSE](LICENSE) is the upstream text.
- Changes from upstream:
  - Each upstream `SKILL.md` became one reference file of the same name.
  - `motion-graphics.md`: trailing spaces removed. The rendered text does
    not change.
  - `ugc-editing.md`: four Markdown line breaks changed from two trailing
    spaces to a trailing backslash. The rendered text does not change.
  - This `SKILL.md` is new.

## Update from upstream

1. Clone `palmier-io/palmier-skills` into an empty scratch folder.
2. Copy each upstream `SKILL.md` over the reference file of the same
   name.
3. Remove trailing spaces again, and keep each Markdown line break as a
   trailing backslash.
4. Add a row to the table above for a new upstream skill. Remove the row
   and the file for a removed one.
5. Update the commit, the date, and the list of changes above.
