# Astro Journal

A Flutter app built from the interview Figma design. It covers the **Home**,
**Journal** and **Insights** screens of an astrology companion app. All data is
mocked locally, so there's no backend to set up.

## Demo

https://github.com/user-attachments/assets/REPLACE_WITH_UPLOADED_VIDEO_ID

If the player doesn't load, the recording is at
[docs/video/app_demo_github.mp4](docs/video/app_demo_github.mp4).

## Running it

Requires Flutter 3.50.0 (stable) / Dart 3.14.0.

```bash
flutter pub get
flutter run              # any connected device
flutter run -d chrome    # web
```

I tested it on the iPhone 17 simulator, the iPad Air 11-inch simulator and a
Pixel 7 emulator. `flutter analyze` reports no issues.

## What's implemented

- **Home**: greeting header, a "life clock" that ticks every second, goal card
  with a working create-goal flow, today's horoscope (expandable), numerology
  card, and the journal cover that opens the Journal tab.
- **Journal**: month chips to filter entries, recent entries list, add-entry
  form with validation, entry detail page and an empty state.
- **Insights**: period tabs (yesterday to year), an animated birth-chart wheel
  where tapping a badge brings that sign to the centre, plus astrology and
  numerology sections.
- **Goals**: the design has a Goals tab but no screen for it, so I kept it
  minimal and reused the goal card from Home.

Each tab keeps its own state (scroll position, selected month, selected
period), and Android back closes nested pages before leaving the app.

## Tech stack

- `flutter_bloc` + `equatable` for state (Cubits with immutable states)
- `go_router` for navigation, with a `StatefulShellRoute` for the tabs
- `get_it` for dependency injection
- `flutter_svg` for the Figma vector assets
- `material_ui` for Material widgets (moved out of the SDK in Flutter 3.50)

The life clock, chart wheel and decorations are custom painters, so no chart or
animation packages are needed.

## Code structure

I split each feature into domain / data / presentation layers (Clean
Architecture, kept simple):

```
lib/
  main.dart
  app/
    app.dart                   MaterialApp.router + top-level BlocProviders
    app_router.dart            routes and the tab shell
    app_shell.dart             bottom bar / side rail
    dependency_injection.dart  get_it setup
  core/
    constants/                 asset paths
    theme/                     colors, text styles, spacing, radius, shadows
    utils/                     layout breakpoints, motion, view status
    extensions/                date formatting
    routing/                   route names and paths
    widgets/                   shared widgets (nav bar, buttons, sheets, cards)
  features/
    home/  journal/  insights/  goals/
      domain/        entities, repository interfaces, use cases
      data/          models, mock data sources, repository implementations
      presentation/  cubit/, pages/, widgets/
```

- **Domain** holds the business rules, such as the age calculation in
  `LifeClock.between` and the input validation in `AddJournalEntry` / `AddGoal`.
- **Data** sources return JSON-like maps after a short delay, so loading states
  are visible. New journal entries and goals are kept in memory only.
- **Presentation** widgets only read Cubit state and call Cubit methods. They
  never touch the data layer directly.

## Key decisions

- **Separate `LifeClockCubit`**: the clock ticks every second, so it has its own
  Cubit. That way the rest of Home doesn't rebuild every second.
- **Cubits are created above the router**, so switching tabs never recreates them.
  `InsightsCubit` also caches each period's report.
- **Responsive layout**: under 600pt the app uses the phone layout from Figma.
  From 600pt it switches to two columns, and from 1024pt the bottom bar becomes
  a side rail.
- **Animations** (section reveals, clock rings, chart wheel, tab cross-fades)
  respect the system's reduced-motion setting through `AppMotion.resolve`.
- **Performance**: no `Opacity` or `ShaderMask` on large areas. Glows are
  pre-rendered images, and the clock paints inside separate repaint
  boundaries.

## Screenshots

| Home | Journal | Insights |
|---|---|---|
| <img src="docs/screenshots/iphone/home.png" width="220" alt="Home"> | <img src="docs/screenshots/iphone/journal.png" width="220" alt="Journal"> | <img src="docs/screenshots/iphone/insights.png" width="220" alt="Insights"> |

| Horoscope expanded | New entry | Birth chart |
|---|---|---|
| <img src="docs/screenshots/iphone/home_horoscope_expanded.png" width="220" alt="Horoscope expanded"> | <img src="docs/screenshots/iphone/journal_new_entry.png" width="220" alt="New entry"> | <img src="docs/screenshots/iphone/insights_taurus.png" width="220" alt="Birth chart"> |

<details>
<summary>iPad</summary>

| Home | Journal | Insights |
|---|---|---|
| <img src="docs/screenshots/ipad/home.png" width="280" alt="Home"> | <img src="docs/screenshots/ipad/journal.png" width="280" alt="Journal"> | <img src="docs/screenshots/ipad/insights.png" width="280" alt="Insights"> |

</details>

There are more screenshots in [docs/screenshots/iphone](docs/screenshots/iphone)
and [docs/screenshots/ipad](docs/screenshots/ipad).

## Known limitations

- Some Insights illustrations are 1x crops from the design, so they look a bit
  soft on high-density screens. Swapping in higher-resolution PNGs needs no code
  changes.
- `flutter_svg` doesn't render SVG blur and noise filters, so I rebuilt those
  effects with gradients and blurs.
- The design's sample content is inconsistent: the user is a Gemini on Home, a
  Cancer on Insights, and the journal shows Libra. I kept the copy as designed
  but unified the name and birth date.
- Nothing is saved after the app restarts (by design).
