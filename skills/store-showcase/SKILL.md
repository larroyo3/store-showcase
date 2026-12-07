---
name: store-showcase
description: >-
  Turns an app's raw screens into an agency-grade screenshot set for Google Play and/or
  the App Store (iPhone): huge poster headlines, UI elements that break out of the phone,
  one continuous strip that flows from screenshot to screenshot, and a brand identity read
  from the app's own code. Captures the screens itself on an Android emulator or iOS
  simulator (or uses goldie, or screenshots the user provides), then renders upload-ready
  PNGs with HTML and headless Chrome. Use this skill whenever the user wants to create,
  improve, redo, modernize, or make more professional or more distinctive their store
  screenshots, Play Store or App Store listing, or store visuals, or finds their current
  screenshots generic or boring, even if they don't name this skill. Also triggers in other
  languages, e.g. French: "refais mes captures Play Store", "rends ma fiche App Store plus pro".
---

# store-showcase: a store listing with personality

Most store screenshots look the same: a neutral or gradient background, a generic phone frame, a small centered caption. This skill does what a design studio would do instead. It recomposes the app's real screens into a series of posters in the app's own brand, readable as one continuous strip when the user scrolls the listing.

**Paths.** `SKILL_DIR` below is this skill's base directory (shown when the skill loads). Everything else is relative to the user's app repo.

**Language.** Talk to the user in their language. Write the headlines in the language of the listing (the app's main locale, or ask if the app ships several). The references below are in English but the examples are in French: the method doesn't depend on the language.

## What you deliver

One folder per store in the app repo, by default `store-showcase/play-store/` and `store-showcase/app-store/` (follow the repo's convention instead if it already keeps store assets somewhere, e.g. `fastlane/`, `store/`, `docs/`):

```
store-showcase/play-store/
├── brief.md            brand identity + storyboard (what was decided, and why)
├── index.html          the source: every screenshot on a single strip
├── render.sh           headless Chrome render
├── assets/screens/     raw screen captures
├── assets/fonts/  assets/logo/
└── out/
    ├── strip.png       every screenshot side by side, as one image (what you show first)
    └── 01.png … 0N.png the files to upload: 1080 × 1920 for Play, 1320 × 2868 for the App Store
```

Read `SKILL_DIR/references/principles.md` before designing: it says what makes an agency-grade listing. Then look at the two finished sets in `SKILL_DIR/references/examples/`: `alea/` (neo-brutalist, Play Store, French) and `potling/` (soft, App Store, English). Open each `strip.jpg` first; an image is worth more than any description. They come from the same template and look nothing alike, because the brand decides: take the method, not either look.

## Step 0: which stores, and what we start from

**Stores.** Both stores share the design but not the files (incompatible sizes, and Apple rejects anything that looks like Android): one store = one folder = one set of raw captures from that platform. Look at the repo: Android-only or iOS-only app, don't ask, target that store and say so. Cross-platform app (Kotlin Multiplatform, React Native, Flutter, …): ask which one or both, even if the user named only one. If `goldie/goldie.config.ts` exists, its `devices` answer the question (`pixel-*` = Play, `iphone-*` = App Store). For the App Store, read `SKILL_DIR/references/ios.md`.

**What exists already.**

```bash
grep -rl --include=index.html 'data-panels' . 2>/dev/null | grep -v node_modules   # an earlier showcase
ls goldie/out/raw/*/ 2>/dev/null                                                  # goldie's raw captures
```

- **A showcase exists** (an `index.html` with `data-panels`, next to a `brief.md`): this is a follow-up. Read `brief.md` and `index.html`, make the requested change, render, check. Don't redo the storyboard.
- **Only a `brief.md`**: an earlier session stopped before capturing. Keep the brief, capture, then resume at step 2.
- **Raw captures exist**: goldie's (`goldie/out/raw/<device>/*.png`), or plain screenshots the user provides (portrait, no frame, 1080 px wide or more). Use them. For goldie's, check the date in `manifest.json`: if the app changed since (git log), offer to recapture first.
- **Framed or captioned screenshots only** (an old listing): they show what to beat, but you still need raw screens. Capture them.
- **Nothing yet**: capture the screens yourself on an emulator or simulator, following `SKILL_DIR/references/capture.md`. If the goldie plugin is installed (a `goldie:goldie` skill in your list), you may hand the capture to it instead: it also writes replayable flows and renders the store preview video. Don't install goldie unless the user wants that video.

Aim for 4 to 6 screens that tell the app's story, with realistic data. Copy the chosen raw screens into `assets/screens/` of the working folder (`goldie/out` is git-ignored and regenerated).

## Step 1: the brand brief

Follow `SKILL_DIR/references/brand.md` to find colors, fonts, logo, icons, graphic language and voice in the app's code. Write `brief.md`: palette with each color's role, fonts, graphic language (outlines? hard or soft shadows? radii? tilts?), signature components worth breaking out of the screen, voice (formal or casual, the app's own words), don'ts.

This is what makes the result unique. Applied without a brief, the template gives every app the same look. The template provides building blocks; the brand decides how they look.

## Step 2: the storyboard

Add to `brief.md` a table with one row per screenshot: role, headline, subline, screen, element that breaks out of the screen, background, and what carries the continuity across the strip. The story arc and writing rules are in `references/principles.md`. Check every claim in the sublines against the code.

Then go straight to building: a render takes seconds, and the user judges images better than a table. They can change the words afterwards.

## Step 3: build

```bash
mkdir -p store-showcase/play-store && cp -R "SKILL_DIR/assets/template/." store-showcase/play-store/
```

In `index.html`:

1. `<body data-panels data-w data-h>` and `--W`/`--H`: number and size of the screenshots. For the App Store, the iPhone settings and the `.phone--ios` phone from `references/ios.md`; if a Play version exists already, derive from it as described there rather than starting over. Set `<html lang>` to the listing's language.
2. `@font-face` and the `:root` tokens: those of the brief (the template is set to neo-brutalist; `references/brand.md` gives the values for the soft style).
3. One `<section class="p">` per screenshot, offset by `--W`: headline `.h`, subline `.sub`, phone `.phone` (`--rot` to tilt it, `--sw` for its size), then the element that breaks out of the screen:
   - `.lift` cuts a region out of the raw capture and lays it, enlarged, exactly over the original: `data-on="ph2" data-box="x,y,w,h"` (fractions of the screen), `data-scale`, `data-rot`, `data-shift`, radius `--r`. Works for any app.
   - `.pop` lays a component rebuilt in HTML/CSS at the same spot (`data-at="fx,fy"`). Sharper; required if the element is tilted in the app, sits on a busy background, or is enlarged beyond ×1.8. If the app has a web design system or CSS tokens, use its real classes.
   - Placement accounts for the phone's tilt: never compute positions by hand. To read the fractions, `./render.sh grid 2` (screenshot 2 with a 10 % grid), or argent's `describe` on the open screen (frames are already normalized between 0 and 1).
4. Decorations, only if they exist in the app's vocabulary: `.tape` (a banner across the whole strip), `.bubble`, `.sticker`, `.pin`, `.rays` (inside a `.clip`). Paste the app's icon paths into `ICONS`.

Two complete examples to read: `references/examples/alea/index.html` (rebuilt components, continuous banner, speech bubbles, badge pins) and `references/examples/potling/index.html` (built on this template in the soft style: cut-outs with `.lift`, one rebuilt card with `.pop`, a vine across the strip, iPhone settings), with its `brief.md`.

## Step 4: render and look, at least twice

```bash
cd store-showcase/play-store && ./render.sh && ./render.sh check
```

`./render.sh` writes `out/strip.png` and `out/01.png …`; `./render.sh check` writes reduced views into `out/check/` (whole strip, each screenshot, headlines at full size, 300 px thumbnails). Look at them as described in `references/pitfalls.md` and run its checklist. The first version always has flaws you only see in the image: punctuation dropping onto the next line, a broken-out element that doesn't cover its original, a headline overflowing, a headline that repeats the screen's own title. Fix, render again, look again. `./render.sh strip` re-renders only the strip, for quick iterations.

## Step 5: deliver

Show `out/strip.png` first: all screenshots stuck together as one image, as they appear when scrolling the listing, with what flows from one to the next. Then give:

- the paths of `out/01.png …` and their size (1080 × 1920 for Play, 1320 × 2868 for the App Store): these are what gets uploaded, not the strip;
- the storyboard as a table (headline and broken-out element per screenshot), so the user can change a word easily;
- what wasn't touched: the preview video (goldie makes one; for Play it's a YouTube link the user publishes);
- what's left to decide: one more screenshot, another hook, a 1024 × 500 Play feature graphic in the same style if the listing has none (same method, a single section).

Don't upload anything to the Play Console or App Store Connect, and don't commit unless asked.

## Common follow-ups

| Request | Where | Then |
|---|---|---|
| Change a headline or subline | the section in `index.html`, and the storyboard row in `brief.md` | `./render.sh`, check that screenshot and its headline at full size |
| One more screenshot, or reorder | a section, `data-panels`, the `left` of backgrounds and sections | `./render.sh` |
| A screen changed in the app | recapture it (`references/capture.md`, or goldie's `capture`), copy it into `assets/screens/` | `./render.sh`, check broken-out elements still cover their original |
| Another language | copy `index.html` to `index.<locale>.html` with translated text and that language's captures | `HTML=index.<locale>.html OUT=out-<locale> ./render.sh` |
| The App Store too | iPhone captures, then `store-showcase/app-store/` derived from the Play version (`references/ios.md`) | `./render.sh`, Apple-specific checks in `references/ios.md` |
