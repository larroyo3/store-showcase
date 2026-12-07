# App Store (iPhone)

Both stores share the design: storyboard, headlines, brand brief, choice of broken-out elements, and nearly all the HTML. They don't share files:

- **Incompatible sizes.** Apple wants an exact size (iPhone 6.9": 1320 × 2868, or 1290 × 2796); Play rejects an image whose long side is more than twice the short side, which rules out these iPhone sizes. And the iPhone is taller (≈ 2.17 vs 1.78): recompose, don't stretch.
- **Nothing Android at Apple** (App Store guideline 2.3.10): no Android status bar or gesture bar in the screens, no hole-punch phone, no "Google Play" or "Android" in the text. So you need real iPhone captures.
- **Video.** The App Store preview is a 15 to 30 s screen recording uploaded to App Store Connect; goldie makes one to Apple's rules. This skill doesn't touch it.
- **Count.** Up to 10 screenshots per language (2 to 8 on Play).

## iPhone captures

- On an iPhone 16 or 17 Pro Max simulator (1320 × 2868 screen): see `capture.md`.
- With goldie: `"iphone-6.9"` in `devices` of `goldie/goldie.config.ts` (the flows are shared with Android if their selectors hold on both). It needs a Release simulator build (`.app`). Raw captures land in `goldie/out/raw/iphone-6.9/`.
- **iPad**: only if the app runs on iPad (Apple then requires 13" iPad screenshots, 2064 × 2752). It's a different, nearly square composition: a separate folder and strip.

## Render: same coordinates as Play, a taller screenshot

Keep the 1080 CSS px width of the Play version; the iPhone screenshot is then 2347 CSS px tall, and `render.sh` scales ×1.222 at render time, then crops to exactly 1320 × 2868:

```html
<body data-panels="5" data-w="1080" data-h="2347" data-out-w="1320" data-out-h="2868">
```
```css
:root { --W: 1080px; --H: 2347px; }
```

The PNGs come out without an alpha channel (Apple rejects alpha).

## Deriving the App Store version from the Play version

1. `mkdir -p store-showcase/app-store && cp -R store-showcase/play-store/{index.html,render.sh,brief.md,assets} store-showcase/app-store/`, then replace `assets/screens/` with the iPhone captures, keeping the same file names.
2. The `<body>` attributes and `--H` above.
3. Every `class="phone"` becomes `class="phone phone--ios"` (Dynamic Island, iPhone corners).
4. The extra 427 CSS px of height: enlarge the phones (`--sw` 760 to 800) or move them down. `.lift` and `.pop` follow their phone automatically; move free elements by hand (bubbles, stickers, pins, banner).
5. `./render.sh grid N` and readjust each `data-box`: on iOS the status bar, home indicator and native components (navigation bar, sheets) shift elements.
6. Reread the text: nothing about Android or Google Play.

For an iOS-only app, start from the template with these settings.

## Apple-specific checks

- Every screenshot is exactly 1320 × 2868 (`render.sh` warns otherwise).
- The screens show an iOS status bar and the iPhone home indicator, no Android icons.
- The phone has the Dynamic Island, no hole-punch camera.
- The screenshots show the app in use (guideline 2.3.3): the first can be a poster, but with UI.
