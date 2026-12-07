# What makes an agency-grade store listing

Look at the two finished sets before designing: `examples/alea/strip.jpg` (neo-brutalist brand, Play Store, French listing) and `examples/potling/strip.jpg` (soft brand, App Store, English listing). Their sources are the `index.html` next to each image. Same six levers, opposite looks.

The usual screenshots ("before") all share the same flaw: a neutral or gradient background, a generic phone frame, a small centered caption above. Nothing in them comes from the brand, and nothing catches the eye while scrolling. Agency sets look nothing like that, and they all pull the same six levers.

## The six levers

1. **A poster headline per screenshot.** It takes about a quarter of the height, on two lines at most, in the app's display font. It must read as a thumbnail (≈ 300 px wide in the Play Store). A one-sentence subline, smaller, says concretely what the screen does, with the part that matters in bold.
2. **An element that breaks out of the screen.** A card, a list row, a button, a counter, a chip: lift it out of the phone, enlarge it (×1.3 to ×2.7), tilt it slightly and lay it **exactly over its original**, which disappears underneath. This is what gives depth: the result card hovering above the phone, the to-do row picked up mid-drag, the big primary button floating over the bottom of the screen (the ticket and the jokers counter in the Aléa set, the task row and the streak card in the Potling set).
3. **The phone treated as a brand object, and cropped.** Shell and shadow in the app's graphic language (ink outline and hard offset shadow for a neo-brutalist style; white shell and soft blurred shadow for a soft style). The phone runs off the bottom or a side: never a whole, centered, well-behaved phone.
4. **Continuity across screenshots.** The screenshots read as one strip: a banner, a shape, an arrow, an object crosses from one to the next. Backgrounds alternate (strong / light) to give rhythm. Each screenshot must still stand on its own.
5. **The brand's world.** Stickers, stamps, mascot, speech bubbles, objects, badge pins: only vocabulary the app already has (its design system, its screens, its tone). Don't invent a mascot or a style the app doesn't have.
6. **The first screenshot is a poster.** Logo + promise. It's the one shown in search results: it must say what the app does in one second, and still show UI (store rules want the app visible).

## Story arc (adapt it)

| # | Role | Typical screen | What breaks out |
|---|---|---|---|
| 1 | Hook: the problem or the promise | home / main action | the main call to action, or bubbles telling the problem |
| 2 | The key moment | the result, the card, the detail | the result card, with its seal or badge |
| 3 | What sets the app apart | the most original screen | a row, a setting, a counter |
| 4 | Reward / progress | level, stats, achievements | the chip, the number, the chart |
| 5 | Collection / wrap-up | profile, history, rich settings | badges as pins, stat tiles |

Play accepts 2 to 8 screenshots; 4 to 6 are enough, and the first 3 matter most. Follow the order of the user's story, not the order of the tabs.

## The words

- Headline: a verb or a benefit, in the app's voice (formal or casual like the app, its own words). Target: 2 lines of 10 to 12 characters at maximum size. Examples from the Aléa set: « ZÉRO DÉBAT. UN BOUTON. » (no debate, one button), « LE HASARD TRANCHE. » (chance decides), « TU Y VAS. TU MONTES. » (you go, you level up). From the Potling set: "Happy plants, zero guessing.", "Find their sunny spot.", "See them thrive."
- The headline doesn't repeat the title of the screen visible in the phone: they complement each other (the headline answers, the screen shows).
- Small linking words in small type ("or", "with"): only if the font and the brand suit it; with two very short lines it's often cleaner to set everything large.
- Check every claim against the code or the screens: number of badges, features, being free. A screenshot promises nothing the app doesn't do.

## Store rules

- Google Play, phone: 1080 × 1920 (9:16) PNG or JPEG, 8 MB max, 2 to 8 screenshots. At least 4 screenshots of at least 1080 px to be eligible for featuring.
- Play metadata policy: no rankings or awards ("#1", "best app"), no ratings or download counts, no prices or promotions, no calls to action like "Download now". Many agency sets break these rules ("#1", "250k chats"): don't copy that.
- App Store: iPhone 6.9", 1320 × 2868, up to 10 screenshots, nothing Android. Everything is in `ios.md`.
- The store rounds the corners and leaves gaps between screenshots: keep text and key elements 70 px or more from the edges.
