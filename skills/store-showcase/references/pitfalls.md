# Pitfalls and visual checks

Every one of these flaws happened on a real set and only showed up in the render. Look at every render, never at the HTML alone.

## How to look

`./render.sh check` writes everything into `out/check/`:

- `strip.png`: the whole strip, reduced. Shows the rhythm, overflows between screenshots, and the continuity.
- `01.png …`: each screenshot reduced to about 1100 px tall, one by one.
- `01-headline.png …`: the top of each screenshot at full size. That's where punctuation collisions show.
- `01-thumb.png …`: each screenshot 300 px wide, as in the store. The headline must be readable.

And `./render.sh grid N`: screenshot N with a 10 % grid on its screen, to read the fractions for `data-box` / `data-at` (`./render.sh grid` for the whole strip).

## Typography

- **An accent rising into the line above.** With tight leading (0.9), the accent of an É, È or Ù on line 2 hits line 1. Put accented words on line 1, or rephrase. (« FINI LES / DÉBATS » read as « FUNI ».)
- **A comma at the end of a line dropping onto the next line.** It lands on a letter and reads as an accent (« TU Y VAS, / TU MONTES » read as « MONTÉS »). Prefer a period; otherwise `<span class="cm">,</span>` lifts it.
- **A headline overflowing** to the right or into the next screenshot: one size per screenshot (inline `font-size`), at least 60 px of right margin. Condensed fonts are deceptive: measure in the render.
- **A brand accent on a letter** (like the orange É in the Aléa logo): reproduce it only if the app does, with the font's glyph rather than a drawn shape.

## Elements that break out of the screen

- **It must cover its original.** Otherwise the same element shows twice. `data-on` + `data-box`/`data-at` handle it; check in the render. An element larger than its original also hides its neighbors: make sure it doesn't hide important information (in the Aléa set, the jokers counter first hid the ticket number).
- **Cut-out (`.lift`) or rebuilt (`.pop`).** A cut-out works for any app, but it takes the surrounding background with it: corners in the screen's color if the radius (`--r`) doesn't match, bits of neighbors if the element is tilted in the app or overlapped by another. In those cases, rebuild the component in HTML/CSS with the app's tokens. Beyond ×1.8 its size in the phone, a cut-out gets blurry: rebuild.
- **Bubbles or stickers laid over UI text** leave bits of words sticking out, which looks like a bug. Put them off the screen, on the shell or the background, or cover the text completely.
- **Same color as the background** (a blue button on a blue background): it needs an outline or a shadow to stand out.

## Composition

- **Headline / screen duplicate**: if the screen already shows the same phrase as the headline, change the headline.
- **A decoration overflowing by accident** (rays, glow) into the next screenshot: put it inside `<div class="clip">`. What crosses must be intentional, like the banner.
- **Too many elements**: one broken-out element per screenshot, plus one decoration at most. Beyond that it becomes noise.
- **Brand rules**: reread the don'ts in the brief (for Aléa: no orange text on light backgrounds, no emoji, fixed tilts).

## Technical

- `render.sh` needs Chrome, Chromium, Edge or Brave. It finds the usual installs on macOS and Linux; otherwise `export CHROME=/path/to/chrome`. It passes `--allow-file-access-from-files` (local fonts and images) and `--virtual-time-budget` (waits for loading).
- `goldie/out/` is git-ignored and regenerated: copy raw captures into the working folder's `assets/screens/`.
- Raw captures must be clean (`capture.md`). Otherwise, recapture before drawing.
- Fonts that fail to load fall back silently to a system font: if the headlines don't look like the app, check the `@font-face` paths.
