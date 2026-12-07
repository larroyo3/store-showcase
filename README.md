# store-showcase

**Agency-grade Google Play and App Store screenshots, made from your app's real screens, in your app's own brand.**

[![Claude Code plugin](https://img.shields.io/badge/Claude_Code-plugin-D97757?logo=claude&logoColor=white)](https://claude.com/claude-code) [![MIT licence](https://img.shields.io/badge/licence-MIT-informational)](LICENSE)

A skill for [Claude Code](https://claude.com/claude-code). Ask it to make your store listing stand out: it opens your app on an Android emulator or iOS simulator, captures the screens, reads your brand from the code, and renders upload-ready PNGs that read as one continuous strip.

![Before: Aléa's five Play Store screenshots in a typical template, pale background and generic phone. After: the same screens as a set made with store-showcase, in Aléa's own brand](docs/before-after.jpg)

<sub>Aléa, an app that picks a bar or restaurant for you: its Play Store set in a typical screenshot template, then the set this skill made from the same screens.</sub>

## What it does

Most store screenshots look the same: a gradient, a generic phone frame, a small caption. store-showcase pulls the levers a design studio would:

- **Poster headlines** you can read as a thumbnail, written in your app's voice.
- **UI that breaks out of the phone**: a card, a row, a button lifted out of the screen, enlarged and tilted, exactly over its original.
- **One continuous strip**: a banner or shape crosses from one screenshot to the next, backgrounds alternate, and every screenshot still stands on its own.
- **Your brand, not a template's**: colors, fonts, icons, shadows and tone come from your code (Compose, SwiftUI, React Native, Flutter, XML themes, design tokens).
- **Store-safe**: exact sizes (1080 × 1920 for Play, 1320 × 2868 for the App Store), no alpha channel, nothing Android in the App Store set, no banned claims ("#1", ratings, prices).

![A five-screenshot App Store set in a soft style, made with store-showcase](skills/store-showcase/references/examples/potling/strip.jpg)

<sub>An App Store set in a soft style, for Potling, a fictional plant-care app. Same skill, opposite brand.</sub>

## Install

In Claude Code:

```
/plugin marketplace add larroyo3/store-showcase
/plugin install store-showcase@store-showcase
```

Or copy `skills/store-showcase/` into `~/.claude/skills/`. The folder follows the open [Agent Skills](https://agentskills.io) format, so other agents that support it can use it too.

## Requirements

- **Chrome, Chromium, Edge or Brave** to render (macOS or Linux; on Windows, use WSL).
- To capture screens: the **Android SDK** with an emulator, and/or **Xcode** with an iPhone simulator (macOS). Or bring your own raw screenshots.
- Optional: the [goldie](https://github.com/kacperkapusciak/goldie) plugin, if you also want replayable capture flows and a store preview video. store-showcase uses its captures when they exist.

## Use

Run Claude Code from your app's repo and ask, in any language:

> Make my Play Store screenshots stand out.

> Redo my App Store screenshots, they look generic.

> Refais mes captures Play Store en plus pro.

The skill then:

1. Picks the stores (asks for a cross-platform app) and finds or captures 4 to 6 raw screens with realistic data and a clean status bar.
2. Writes `brief.md`: your palette, fonts, graphic language, signature components and voice, read from the code.
3. Writes a storyboard (one headline and one broken-out element per screenshot), checking every claim against the code.
4. Builds one HTML strip from a template, renders it with headless Chrome, and reviews the render (thumbnails, headlines at full size) at least twice.
5. Hands you `out/strip.png` (the whole strip, as one image) and `out/01.png …` to upload.

You get a folder per store in your repo:

```
store-showcase/play-store/
├── brief.md          brand + storyboard
├── index.html        the source: edit a headline, re-render in seconds
├── render.sh         ./render.sh, ./render.sh check, ./render.sh grid 2
├── assets/           raw screens, fonts, logo
└── out/              strip.png, 01.png … 05.png
```

Follow-ups are quick: change a headline, add a screenshot, translate the set, or derive the App Store version from the Play one.

It never uploads anything to the Play Console or App Store Connect, and never commits unless you ask.

## License

[MIT](LICENSE). The Aléa example screenshots are © Lucas Arroyo and are included only to show what the skill does. Potling is a fictional app made up for the second example.

## Made by

I'm [Lucas Arroyo](https://github.com/larroyo3), a mobile developer in Lyon, working in Android and Kotlin Multiplatform. I built store-showcase for my own apps, starting with Aléa. Need a mobile app built, or your store listing redone? I take freelance projects through [Acyll Studios](https://acyllstudios.fr).

## Support

If store-showcase made your store listing shine, consider buying me a coffee ☕

<a target="_blank" href="https://buymeacoffee.com/acyll" style="display: inline-block;"><img src="https://img.shields.io/badge/Buy%20Me%20a%20Coffee-ffdd00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black" alt="BuyMeACoffee" height="40" /></a>
