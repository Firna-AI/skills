# Pictures

Use these rules for each finding that a message gives in full to the
user. A picture shows the reader what the words describe. Then the reader
does not have to open the app or the code to find the problem.

A picture has one of two kinds:

- A **screenshot** is a PNG of a screen with a mark on the problem.
- An **illustration** is a drawing of the problem in an SVG file, or in a
  PNG file rendered from it.

## When to give one

- Give the **Picture** field for each finding that a message gives in
  full to the user. A finding in one line, such as under **Fixed** or
  **Open** in a final report, needs no picture.
- A design question may have a picture. It does not need one.
- A problem shows on a screen when a person who opens the screen in one
  state can see it. Examples are a layout, a colour, an overlap, a wrong
  text on a screen, a missing state, and a wrong notice after an action.
  Give a screenshot for such a problem, also when the words describe the
  problem well.
- Give an illustration for each other problem. Examples are a problem in
  code, a test, a script, a log, or a doc source.
- A problem in the text of a doc, such as a wrong word or a wrong rule,
  gets an illustration. A doc problem shows on a screen only when the
  rendered page shows it and the source does not. Examples are a broken
  list, table, link, or image.
- When the fix of a screen problem is committed, give a before-and-after
  screenshot. Put the screen before the fix and after it side by side,
  and label each half. Give it also when the fix only stops an action.
- When you cannot take a screenshot of a screen problem, give an
  illustration of the screen. Add one sentence that names the blocker,
  such as no browser in the session or a screen that needs data that the
  session does not have.
- When you can make no picture, write
  `**Picture:** None, because <the blocker>.` Then name the finding under
  **Checks** in the final report, as the "Final report" section of the
  skill says.

## Who makes it

- The agent that sends the message makes the picture.
- A reviewer and a finding check are read-only. They do not make
  pictures. The reviewer gives a **Picture** line for each finding. For a
  screen problem, the line names the screen, the state, and what to mark.
  For another problem, the line says what the illustration must show.
- The working agent makes the picture after the finding checks, for each
  confirmed finding that it gives in full to the user. It does this also
  when the reviewer gave no line. Then it replaces the line in the
  findings file, or adds the field, as "Saved files" below says.

## Screenshot

1. Open the screen in the state that shows the problem. Use the branch as
   it is now. For the before half of a fixed problem, use the commit
   before the fix, in a temporary worktree.
2. Use only test or seed data. Do not capture a secret, a token, or
   personal data. Crop or cover it when the screen shows it.
3. Capture a PNG file. Use a screenshot tool of your session that writes a
   file, or headless Chrome:

   ```sh
   google-chrome --headless=new --window-size=1280,800 \
     --screenshot="$PWD/<folder>/raw-<number>.png" "<url>"
   ```

4. Use the mobile width of the screen when the problem shows only there.
5. Mark only the problem. Use a box around the problem and a short label
   next to it, such as `1: buttons overlap`. Do not change a source file,
   a mockup, or the page to add a mark.

Draw the marks with ImageMagick. Use `magick` in place of `convert` when
only ImageMagick 7 is installed:

```sh
convert raw-<number>.png \
  -fill none -stroke red -strokewidth 3 -draw "rectangle <x1>,<y1> <x2>,<y2>" \
  -stroke none -fill red -pointsize 16 -annotate +<x>+<y> "<number>: <label>" \
  -crop <width>x<height>+<left>+<top> +repage <number>.png
```

- Read the coordinates from the PNG, not from the page. A screen with a
  pixel ratio of 2 gives a PNG at twice the size of the page.
- Crop the picture to the problem and enough of the screen around it to
  find the place.
- Keep the raw PNG. A new mark then needs no new capture.

## Illustration

Write the SVG as text. Choose the form that shows the problem best:

- **Code:** the lines at the location, with their line numbers, in a
  monospace font. A red box marks the wrong lines.
- **Flow:** a box for each component or step, and an arrow for each call,
  message, or data path. A red mark shows where the flow goes wrong.
- **Timeline:** the events of two actors on parallel lines, in time
  order. A red mark shows the event that comes in the wrong order.
- **Before and after:** two halves side by side, each with a label. Use
  this form for a state or an output that changes wrongly.

Follow these rules:

- Show only what the problem needs. Use the real names and the real lines
  of the code. Do not invent a detail.
- Mark the problem in red, with a label such as `1: deletes the old link`.
  Draw all other parts in black or grey on a white background.
- Set `width`, `height`, and `viewBox`. Keep the width at 900 pixels or
  less. Use a font size of 14 pixels or more.
- Add `xml:space="preserve"` to the `svg` element. Without it, the
  indentation of a code line is lost.
- Use only shapes and text. Do not use a script, an external image, or an
  external font.
- Write `&lt;`, `&gt;`, and `&amp;` for `<`, `>`, and `&` in a text.
- Replace a secret, a token, or personal data with `<redacted>`.

This skeleton marks one line of code:

```svg
<svg xmlns="http://www.w3.org/2000/svg" width="640" height="76" viewBox="0 0 640 76" xml:space="preserve" font-family="monospace" font-size="14">
  <rect width="640" height="76" fill="white"/>
  <text x="12" y="24">41  if (user.role == "admin") {</text>
  <text x="12" y="44">42    deleteAll(items);</text>
  <rect x="6" y="29" width="210" height="21" fill="none" stroke="red" stroke-width="3"/>
  <text x="230" y="44" fill="red">1: runs without a confirm step</text>
</svg>
```

## Check

Look at the picture before you send it. For an illustration, render a
PNG copy and open it. Use `rsvg-convert`, or headless Chrome with the
`file://` path of the SVG:

```sh
rsvg-convert -o <number>.png <number>.svg
```

- The mark must surround the problem, and the label must be readable.
- No text may overlap another text or run off the edge.
- The quoted lines and names of an illustration must match the code.
- The picture must show no secret.

Fix the picture and look again when one of these fails.

## Store

- For a review finding, save the picture as `pictures/<number>.svg` or
  `pictures/<number>.png` in the review folder of the branch. The
  `implementation-review` skill gives the review folder. Use the finding
  number.
- For another item, save it as
  `.context/<topic>/pictures/<number>-<short name>.<svg or png>`. Item
  numbers start again in each message, so the short name keeps an
  earlier picture.
- Keep the raw PNG of a screenshot and the SVG of an illustration.
- Do not commit a picture. The `.context/` folder is git-ignored.

## Link in a message

In a message to the user, give the picture in the **Picture** field in
three parts: one sentence that says what the picture shows and what the
mark marks, the inline image, and a link to the file. Use the path from
the repository root in both links:

```markdown
- **Picture:** The Save and Cancel buttons overlap on the invoice form. The red box marks them.

  ![Item 1: the Save and Cancel buttons overlap](.context/reviews/<branch>/pictures/1.png)

  [Open 1.png](.context/reviews/<branch>/pictures/1.png)
```

The sentence must explain the problem without the picture.

## Saved files

A saved file gives the sentence and the path as text, with no image and
no link. Saved files are the findings file and the other notes under
`.context/`. A Markdown link in a saved file resolves from the folder of
that file, so a path from the repository root breaks there.

```markdown
- **Picture:** The Save and Cancel buttons overlap on the invoice form. The red box marks them. Path: `.context/reviews/<branch>/pictures/1.png`.
```

A plan, a follow-up item, a commit message, and a pull request
description give the sentence only. Git tracks them or GitHub shows them,
and neither can reach a file under `.context/`.

## Again

- When you give a finding again in full, build the inline image and the
  file link from the recorded path.
- An older record names the field **Screenshot**. Read it as the
  **Picture** field.
- Make a new picture when a commit changed the screen or the code at the
  finding's location since the last picture. When that commit is the fix
  of a screen problem, take the before-and-after screenshot.
- When the record has no picture, make it now. This applies also when
  the record has `None, because` with a blocker that is gone. Record the
  new path in the saved file of the finding.
