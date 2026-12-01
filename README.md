# Astro Journal

A Flutter app built from the interview Figma design. It covers the **Home**,
**Journal** and **Insights** screens of an astrology companion app. All data is
mocked locally, so there's no backend to set up.

## Screenshots

| Home | Journal | Insights |
|---|---|---|
| <img src="docs/screenshots/iphone/home.png" width="220" alt="Home"> | <img src="docs/screenshots/iphone/journal.png" width="220" alt="Journal"> | <img src="docs/screenshots/iphone/insights.png" width="220" alt="Insights"> |

| Home page scroll | New entry | Insights page |
|---|---|---|
| <img src="docs/screenshots/iphone/home_horoscope_expanded.png" width="220" alt="Home page scroll"> | <img src="docs/screenshots/iphone/journal_new_entry.png" width="220" alt="New entry"> | <img src="docs/screenshots/iphone/insights_taurus.png" width="220" alt="Insights page"> |

<details>
<summary>iPad</summary>

| Home | Journal | Insights |
|---|---|---|
| <img src="docs/screenshots/ipad/home.png" width="280" alt="Home"> | <img src="docs/screenshots/ipad/journal.png" width="280" alt="Journal"> | <img src="docs/screenshots/ipad/insights.png" width="280" alt="Insights"> |

</details>

### Open journal book (v2.0.0)

| Cover opening | Contents | Page turn | Entry page | Fresh page |
|---|---|---|---|---|
| <img src="docs/screenshots/iphone/journal_book_opening.png" width="160" alt="Cover opening"> | <img src="docs/screenshots/iphone/journal_book_contents.png" width="160" alt="Contents"> | <img src="docs/screenshots/iphone/journal_book_page_turn.png" width="160" alt="Page turn"> | <img src="docs/screenshots/iphone/journal_book_entry.png" width="160" alt="Entry page"> | <img src="docs/screenshots/iphone/journal_book_fresh_page.png" width="160" alt="Fresh page"> |

There are more screenshots in [docs/screenshots/iphone](docs/screenshots/iphone)
and [docs/screenshots/ipad](docs/screenshots/ipad).

## Demo video

<a href="docs/video/app_demo.mp4"><img src="docs/video/app_demo_preview.gif" width="240" alt="App demo"></a>

The preview above is sped up. Click it to watch the full recording
([docs/video/app_demo.mp4](docs/video/app_demo.mp4)).

## Download APK

[Download AstroJournal-release.apk](https://github.com/Shyamprasad07/astro-journal/releases/download/v2.0.0/AstroJournal-release.apk)
(Android, 50 MB). You can also find it on the
[v2.0.0 release page](https://github.com/Shyamprasad07/astro-journal/releases/tag/v2.0.0),
which adds the open journal book. The first version is still on the
[v1.0.0 release page](https://github.com/Shyamprasad07/astro-journal/releases/tag/v1.0.0).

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
- **Open journal book**: tapping the journal cover lifts the book off the page
  (shared Hero) onto a blurred backdrop, and the cover swings open in 3D around
  the spiral binding. Inside, a contents page lists every entry with page
  numbers, and each entry has its own ruled page. Swipe or use the arrows to
  turn pages; the page curls over the spine with perspective and a cast shadow.
  The last page offers "Write an Entry". Closing (✕, back, tapping outside or
  flipping back past the contents) riffles the pages back, shuts the cover and
  returns the book to the Journal tab.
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
- **Book page turns** are driven by one `position` value (leaves turned so
  far), so drags, flings, arrow taps and multi-page jumps share the same
  animation. Only the turning leaf and the one beneath it are built, and each
  page is cached in a `RepaintBoundary` while it rotates.
- **Performance**: no `Opacity` or `ShaderMask` on large areas. Glows are
  pre-rendered images, and the clock paints inside separate repaint
  boundaries.
