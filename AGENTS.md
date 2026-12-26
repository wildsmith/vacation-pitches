# AGENTS.md

## Project purpose

This repository hosts a GitHub Pages Reveal.js presentation for a Spring 2027 adults-only vacation pitch.

The deck is meant to feel polished, tropical, useful, and spouse-friendly. It should not feel like a research dump.

## Current structure

- `index.html` loads Reveal.js 6.0.2, Chart.js, Leaflet, and `slides.md`. It also holds the chart numbers and map pins.
- `slides.md` contains the deck content.
- `assets/css/custom.css` contains the tropical presentation styling.
- `assets/images/frond.svg` is the palm frond used as a background shape.
- `assets/assets.txt` lists expected image filenames and source URLs.
- `assets/CREDITS.md` lists photo credits and licenses.
- `download_images.sh` downloads images into `assets/images/`.
- `scripts/serve.sh` serves the deck at `http://localhost:8000`.
- `spring_2027_vacation_chat_export.md` is the source of the requirements and resort facts. It is private background, not deck content.

## Editing rules

- Keep the main pitch focused on the Top 5 resorts.
- Keep resorts #6 through #15 in the appendix.
- Write to the wife as the audience. She is watching the deck, so do not talk about her in the third person.
- Every resort must be strictly 18+. Flag any that share space with a family resort.
- Off-resort activities are a bonus, not a selling point that changes the ranking.
- Label prices as estimates. Do not present them as quotes.
- Keep slide text concise and conversational.
- Avoid audit-history slides about rejected resorts.
- Avoid nudist or clothing-optional references.
- Avoid AI tells, generic travel clichés, and filler language.
- Avoid em dashes in slide copy.
- Do not add server-side build steps.
- Keep paths relative for GitHub Pages.

## Reveal.js conventions

- Horizontal slide separator: `---`
- Vertical slide separator: `----`
- Top 5 resort sections should remain vertical stacks.
- Appendix resorts should remain vertical stacks.
- Reveal.js 6 plugins load from `dist/plugin/<name>.js`. The 5.x path `plugin/<name>/<name>.js` no longer exists.

## Layout and design

- The canvas is 1600 x 900 (16:9) and slides are not scrollable. Anything past 900px is cut off, so check every changed slide in a browser.
- Slides are HTML blocks inside `slides.md`. Do not put blank lines inside a block, because Markdown ends the block there.
- Reuse the existing layouts: `.panel` over a `.bleed` photo, `.band` with `.reasons`, `.lineup`, `.mosaic`, `.pass`, `.steps`, `.verdict`, `.detail`, and `.pair`.
- `--bx` and `--by` stretch full-bleed pieces to the window edge. Use them for anything that touches an edge.
- Each Top 5 resort keeps its own color everywhere: `.r1` to `.r5` in the CSS and `COLORS` in `index.html`. Change both together.
- Fonts: Yeseva One for headings, Yellowtail for short script accents, Plus Jakarta Sans for everything else.
- Keep body text at 24px or larger so it reads on a TV.

## Asset rules

- Store deck images in `assets/images/`.
- Keep manifest entries in `assets/assets.txt` using `filename|url`.
- When replacing an image, preserve the filename unless also updating `slides.md`. Update its alt text and `assets/CREDITS.md`.
- Do not use `source.unsplash.com`. It has been shut down.
- Do not commit very large video files.

## Accessibility and readability

- Add descriptive alt text for images.
- Use high-contrast text over busy imagery.
- Keep tables small enough to read on a TV.
- Make the deck easy to cast and navigate with arrow keys.

## Deployment assumptions

The project should remain compatible with static GitHub Pages hosting from the repository root.
