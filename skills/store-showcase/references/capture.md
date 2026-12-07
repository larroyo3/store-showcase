# Capturing the raw screens

The showcase is only as good as its raw captures. What you want, for every screen:

- **Portrait, unframed, full resolution**: 1080 px wide or more (a Pixel emulator gives 1080 × 2400, an iPhone Pro Max simulator 1320 × 2868). All screens from the same device.
- **Realistic data**: a filled-in app, not an empty state. Names, places, numbers that look lived-in. If the app starts empty, seed it: a debug seed flag, a test account, a fixture import, or go through the flows to create the content. Ask the user for a test account if login is required; never invent credentials.
- **A clean status bar**: 9:41, full battery, no notifications.
- **No debug overlays**: no debug banner (Flutter `debugShowCheckedModeBanner: false` or a profile build), no React Native dev menu or LogBox, no Android "Debug" ribbon, no developer toasts.
- **4 to 6 screens** that tell the story from the storyboard arc in `principles.md`, plus one or two spares.

Save them as `assets/screens/01.png …` (or meaningful names) in the working folder.

## Two ways to drive the device

- **argent tools** (MCP tools named `…argent__…`: `list-devices`, `boot-device`, `launch-app`, `describe`, `gesture-tap`, `screenshot`, …; they come with the goldie plugin or on their own): boot, launch, read the screen tree, tap, type. The most autonomous route. `describe` also gives element frames normalized 0–1, handy later for `data-box`.
- **Plain CLI** (`adb`, `xcrun simctl`): enough to boot, install, open deep links and take screenshots. For navigation without argent, use deep links when the app has them; otherwise tell the user which screen you need, let them navigate, and capture when they say it's ready.

## Android emulator

```bash
emulator -list-avds                          # pick a phone AVD (Pixel, 1080 px wide)
emulator -avd <name> -no-snapshot-save &     # or argent's boot-device
adb wait-for-device && adb shell getprop sys.boot_completed   # wait for "1"
```

Build and install the app with the project's usual command (`./gradlew installDebug`, `npx expo run:android`, `flutter run --profile`, …), choosing a variant without debug overlays. Then clean the status bar with demo mode:

```bash
adb shell settings put global sysui_demo_allowed 1
adb shell am broadcast -a com.android.systemui.demo -e command enter
adb shell am broadcast -a com.android.systemui.demo -e command clock -e hhmm 0941
adb shell am broadcast -a com.android.systemui.demo -e command battery -e level 100 -e plugged false
adb shell am broadcast -a com.android.systemui.demo -e command network -e wifi show -e level 4
adb shell am broadcast -a com.android.systemui.demo -e command notifications -e visible false
```

For each screen: navigate (argent, `adb shell am start -a android.intent.action.VIEW -d "<deep link>"`, or the user), wait for animations to settle, then:

```bash
adb exec-out screencap -p > assets/screens/01.png
```

At the end: `adb shell am broadcast -a com.android.systemui.demo -e command exit`.

## iPhone simulator

Needs a Mac with Xcode. No Apple Developer account is required for the simulator.

```bash
xcrun simctl list devices available | grep -i "pro max"    # 6.9" screen: iPhone 16/17 Pro Max
xcrun simctl boot "<udid>" && open -a Simulator             # or argent's boot-device
```

Build for the simulator and install (`xcodebuild … -sdk iphonesimulator`, then `xcrun simctl install booted <App.app>`; or `npx expo run:ios`, `flutter run`, the KMP iOS run configuration). Then:

```bash
xcrun simctl status_bar booted override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
xcrun simctl openurl booted "<deep link>"                   # if the app has deep links
xcrun simctl io booted screenshot assets/screens/01.png
xcrun simctl status_bar booted clear                        # at the end
```

`simctl` can't tap: navigate with argent or ask the user.

## Or hand it to goldie

goldie (a public Claude Code plugin, github.com/kacperkapusciak/goldie) explores the app, writes replayable flows, captures raw screens into `goldie/out/raw/<device>/`, and renders a store preview video. Worth it when the user wants the video too, or plans to recapture often. If the `goldie:goldie` skill is in your list, run it and tell it what you need: 4 to 6 screens that tell the story, realistic data, clean status bar, no debug overlay, and the chosen stores (`pixel-10-pro` for Play, `iphone-6.9` for the App Store).

If it isn't installed and the user wants it: it's third-party code added to their Claude Code, so ask first. `claude plugin list` (enable it with `claude plugin enable goldie@goldie` if it's only disabled), otherwise:

```bash
claude plugin install goldie --marketplace kacperkapusciak/goldie
```

If the command needs interactive confirmation, suggest the user type it with `!` in front. A newly installed plugin usually loads at the next start: write `brief.md` first (step 1 doesn't need captures), then ask the user to restart Claude Code and ask again; the next session picks up what exists. goldie has its own requirements (Node 20+, ffmpeg, and others listed in its README): check them and say what's missing instead of installing them yourself.

Without goldie there is no preview video: say so when delivering.
