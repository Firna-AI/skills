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
  full to the user.
- A finding in one line needs no picture. Examples are the lines under
  **Fixed** and **Open** in a final report.
- A finding that a check removed needs no picture. Its problem is not
  real, so a mark would show a false problem.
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
- A fixed finding gets a before-and-after picture. A fixed finding has a
  committed fix in its record. Give the picture also when the fix only
  stops an action.
  - The before half shows the commit before the first fix commit.
  - The after half shows the last fix commit.
  - Label each half with its word and its commit.
- When you cannot take a screenshot of a screen problem, give an
  illustration of the screen. Add one sentence that names the blocker.
  Examples are no browser in the session, or a screen that needs data
  that the session does not have.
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
- The working agent makes the picture when it writes the first message
  that gives the finding in full. It does this also when the reviewer
  gave no line.
- Draw an open finding from the branch as it is then. Draw a fixed
  finding from the commits that its halves name.
- Then replace the line in the findings file, or add the field. "Saved
  files" below gives the form.

## Screenshot

1. Open the screen in the state that shows the problem. Use the commit
   that "Who makes it" names. Check out an older commit in a temporary
   worktree.
2. Use only test or seed data. Do not capture a secret, a token, or
   personal data. Crop or cover it when the screen shows it.
3. Capture a PNG file. Use a screenshot tool of your session that writes a
   file, or headless Chrome:

   ```sh
   google-chrome --headless=new --window-size=1280,800 \
     --screenshot="$PWD/<folder>/raw-<number>.png" "<url>"
   ```

   On macOS, use the Chrome program in place of `google-chrome`:
   `"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"`.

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
- **Before and after:** two halves, one above the other, each with a
  label. Use this form for a fixed finding. Use it also for a state or an
  output that changes wrongly.

Follow these rules:

- Show only what the problem needs. Do not invent a detail.
- Copy the names and the lines from the commit that the picture shows.
- Mark the problem in red, with a label such as `1: deletes the old link`.
  Draw all other parts in black or grey on a white background.
- Set `width`, `height`, and `viewBox`. Keep the width at 900 pixels or
  less. Use a font size of 14 pixels or more.
- Add `xml:space="preserve"` to the `svg` element. Without it, the
  indentation of a code line is lost.
- Use only shapes and text. Do not use a script, an external image, or an
  external font.
- Write `&lt;`, `&gt;`, and `&amp;` for `<`, `>`, and `&` in a text.
- Replace a secret, a token, or personal data with `[redacted]`.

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
PNG copy and open it. Use the first way that works:

- `rsvg-convert -o <number>.png <number>.svg`
- Headless Chrome with the `file://` path of the SVG, as in the
  screenshot capture step.
- On macOS, Quick Look: `qlmanage -t -s 900 -o <folder> <number>.svg`.
  It writes `<number>.svg.png`.
- A screenshot tool of your session, on the `file://` path of the SVG.

Check these points:

- The mark must surround the problem, and the label must be readable.
- No text may overlap another text or run off the edge.
- The quoted lines and names must match the commit that the picture
  shows.
- The picture must show no secret.

Fix the picture and look again when one of these fails.

When no way to render works, check the SVG text:

1. Check the quoted lines and the secrets in the text.
2. Check that the SVG parses. Use `xmllint --noout <number>.svg`, or this
   command:

   ```sh
   python3 -c 'import sys, xml.dom.minidom as m; m.parse(sys.argv[1])' <number>.svg
   ```

3. Send the SVG. Say in its sentence that nobody looked at its layout.
4. Name the blocked render check under **Checks** in the final report.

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
three parts:

1. One sentence that says what the picture shows and what the mark
   marks.
2. The inline image.
3. A link to the file.

Use the path from the repository root in both links:

```markdown
- **Picture:** The Save and Cancel buttons overlap on the invoice form. The red box marks them.

  ![Item 1: the Save and Cancel buttons overlap](.context/reviews/<branch>/pictures/1.png)

  [Open 1.png](.context/reviews/<branch>/pictures/1.png)
```

The sentence must explain the problem without the picture.

## Saved files

A saved file gives the sentence, the path, and the commit as text. It
gives no image and no link. The commit is the one that the picture shows.
A before-and-after picture gives both commits. Saved files are the
findings file and the other notes under `.context/`. A Markdown link in a
saved file resolves from the folder of that file. So a path from the
repository root breaks there.

```markdown
- **Picture:** The Save and Cancel buttons overlap on the invoice form. The red box marks them. Path: `.context/reviews/<branch>/pictures/1.png`. Commit: `4f2a9c1`.
```

Git tracks a plan, a follow-up item, a commit message, and a pull
request description, or GitHub shows them. None of them can reach a file
under `.context/`. So they give no path:

- A commit message and a pull request description give the sentence
  only.
- A plan and a follow-up item give a picture plan. It is one sentence
  that says what a picture of the item's own problem must show at its
  **Location**, and what the mark must mark.
- When the picture of the source finding was blocked, the picture plan
  also names the blocker.
- A wider fix that is split off plans a picture of its class problem,
  not of the fixed finding.

A picture plan stays true when the source picture is planned, made, or
blocked. The later branch makes a new picture from it.

## Again

- When you give a finding again in full, build the inline image and the
  file link from the recorded path.
- An older record names the field **Screenshot**. Read it as the
  **Picture** field.
- Make a new picture of an open finding when a later commit changed its
  location. Compare with the recorded commit. The location is the screen
  or the code of the finding.
- Make a new picture when the record names no commit.
- When the finding became fixed after its last picture, make the
  before-and-after picture.
- Keep the picture of a fixed finding when its two commits are recorded.
- When the record has no picture, make it now. Do this also when the
  record has `None, because` with a blocker that is gone.
- Record the new path and commit in the saved file of the finding.
