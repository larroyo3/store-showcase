# Finding an app's brand identity

The look of the screenshots comes from the app, not from the template. Before drawing, write `brief.md` in the working folder: palette (hex + role), fonts (files), graphic language, signature components, voice, don'ts, verified claims.

## Where to look, in order

1. **Design docs**: `README`, `DESIGN.md`, `docs/`, a design system folder (`*design-system*`, `tokens.json`, `tokens.css`), Figma links or mockups in the README. A documented design system gives the rules directly (allowed colors, tilts, shadows, tone): follow them, they apply to marketing too.
2. **The theme in code**:
   - Compose / KMP: `*Color*.kt`, `*Theme*.kt`, `*Type*.kt`, `*Shape*.kt`, fonts in `res/font/` or `composeResources/font/`, logo vector drawables in `drawable/`.
   - Android XML: `res/values/colors.xml`, `themes.xml`, `res/font/`.
   - SwiftUI / iOS: `Assets.xcassets/*.colorset`, `Color+*.swift`, fonts declared in `Info.plist` (`UIAppFonts`).
   - React Native / Expo: `theme.ts`, `colors.ts`, `tailwind.config.*`, `assets/fonts/`, `app.json` (icon, splash).
   - Flutter: `ThemeData`, `pubspec.yaml` (fonts, assets).
3. **The app's icons**: vector paths (Compose `ImageVector` / `PathParser`, `drawable/*.xml`, SVG) paste as-is into the template's `ICONS` (24 grid).
4. **Logo**: look for an SVG (design folder, `assets/`, the project's website). An Android vector drawable converts to SVG by hand (`android:pathData` → `d`, `android:fillColor` → `fill`). Failing that, the 512 px store icon as PNG.
5. **Store text and voice**: `fastlane/metadata/`, the `store` block of `goldie/goldie.config.ts`, the app's strings (`strings.xml`, `Localizable.strings`, i18n JSON), product docs. Note formal or casual address, the app's own words, what's banned (emoji, etc.).
6. **The captures themselves**: if none of the above exists, look at the raw screens and note the dominant colors, shapes (radii, outlines, shadows), button style.

## Graphic language: two common families

- **Neo-brutalist / zine** (the Aléa example): thick ink outlines, hard offset shadows, tilted elements, stickers. The template as-is: `--line: 5px`, `--drop: 14px 14px 0 var(--ink)`, `--headline-shadow` as a hard shadow.
- **Soft / rounded** (the Potling example, and most apps): no outline, blurred shadows, large radii, headlines often in sentence case. `--line: 0px`, `--drop: 0 30px 70px rgba(0,0,0,.18)`, `--radius: 36px`, `--headline-case: none`, `--headline-shadow: none`, phone `.phone--soft` or `.phone--bare`.

In between, copy what the app does: if its cards have a 16 dp radius and a light shadow, so do the elements that break out of the screen.

## Fonts

Copy the app's font files into `assets/fonts/` under the template's names (`display.ttf`, `body-regular.ttf`, `body-medium.ttf`, `body-bold.ttf`), or change the `@font-face` rules. If the app has a single family, use its heaviest weight for headlines. If the app uses the system font, pick a close free font (Google Fonts, OFL license), download it, and tell the user.
