# Quotability handoff

Written Dec 31, 2026 for a fresh Claude Code session picking up implementation.
Read this, then `AGENTS.md` (the full rulebook), then `docs/adr/`.

## Goal

A personal app for saving the things people around you say, for one user (the
repo owner), to use daily and later publish to the App Store and Google Play.
Free. iPhone, Android and web.

## Requirements (as the owner gave them, Dec 29)

- Quick capture, typed right then. Only the words are required; speaker,
  place and date are optional. One line, or a back-and-forth with several
  speakers.
- Each turn keeps the speaker, a verb (default "said"), who it was said to,
  and context. A free-text "when" (the situation). Date and place are
  filled in automatically and easy to edit. Place is a label, no map.
- Speakers are typed with suggestions, can be turned into saved people, and
  duplicates can be merged.
- Scroll and search, plus random resurfacing in the app, a home screen
  widget and a daily notification.
- Private quotes are hidden from the widget and notifications, and shown in
  the app only behind Face ID.
- Favourites and tags. Share a quote as an image card or plain text.
- A lock screen / Control Center button and Siri / Shortcuts. No share sheet
  input, no audio.
- Offline first: a local database, with its own sync to a self-hosted
  PocketBase (likely a GCP free e2-micro). Latest edit wins. Optional
  sign-in (Apple, Google) turns on sync and the web app.
- Delete is permanent after a confirm. Import comes later.
- Added for store rules (not asked for by the owner): in-app account
  deletion and data export.

## How work is merged (owner's standing rules)

- Merge PRs yourself once CI is green. The owner doesn't review PRs; they
  review the app at the end.
- Squash-merge, with the PR title as the commit title in conventional format
  (`feat: ...`, `fix: ...`). Rebase onto `main` first if the branch is
  behind. Delete the branch after merging (the repo's auto-delete setting is
  off, so do it by hand).
- Ask the owner before adding a new package.
- Dependabot PRs are not merged automatically; see below.

## Toolchain and checks

Flutter 3.50.4 / Dart 3.14, pinned with FVM (`.fvmrc`). Always go through
`fvm`. Before pushing, run what CI runs:

```bash
fvm dart run build_runner build --workspace   # generated files are committed
fvm flutter gen-l10n && fvm dart run tool/pseudo_localizations.dart
fvm dart format lib test integration_test packages tool
fvm dart analyze --fatal-infos
fvm dart run bloc_tools:bloc lint .
fvm flutter test --coverage
fvm dart run tool/check_coverage.dart coverage/lcov.info 100 packages/
fvm dart run tool/check_packages.dart          # 5 to 10 minutes
fvm flutter test integration_test --dart-define-from-file=config/development.json -d <device>
```

Things the template enforces that catch people out:

- 100% line coverage, leak tracking (undisposed objects fail tests), and
  pseudo-localization tests at 2x text (overflow or a hard-coded string
  fails). Every string is an ARB key in `en` and `es`; names shown in UI go
  through `l10n.personName`.
- No `!`, `as` or `throw` in `lib`. Errors are `Either`/`Option` (fpdart).
  Value objects are freezed with `copyWith: false`, a private constructor
  and a `static create`. Collections in value types are `IList`/`ISet`/`IMap`
  (ADR 23). Every gap, size, radius and duration is a theme token (ADR 22).
- `flutter_hooks` only: no StatefulWidget, no hand-made ValueNotifiers.
- `auto_size_text` and `flutter_animate` were tried and dropped: both fail
  the leak check. The effects are built by hand (`FittedBox`,
  `FavoriteStamp`).
- In widget tests, a lazy `ListView` doesn't build what's below the fold: use
  `scrollUntilVisible`. Taps inside the deck's double-tap detector need
  `pump(kDoubleTapTimeout * 2)`.
- Device tests on Linux CI need `dbus-run-session`, an unlocked
  gnome-keyring, libcurl and xdg-user-dirs (see `.github/workflows/ci.yml`).
  The CI verify job has a 40-minute limit because the package tests are slow.

## What's built (all on `main`)

Features live in `lib/features/`: `quotes`, `people`, `deck`, `settings`,
`offline_data`.

- **Capture** (`/new`): words, speakers with suggestions, five verb chips,
  said-to, situation, place, date, private toggle, tags. A back-and-forth is
  a list of turns.
- **Storage**: Hive through `KeyValueStorage`, one entry per quote on the
  device (ADR 18). Entries saved before a field existed read with its
  default (for example no tags).
- **Saved people**: save a name, rename, recolour, merge (likely duplicates
  first), delete. Names are underlined in the person's colour; only saved
  people get a colour (ADR 19, 20).
- **The deck is home** (ADR 21): one card at a time. Order is on-this-day,
  then favourites not seen for a week, then shuffled. Swipe, pull, double tap
  to favourite, plus buttons. The full list and search moved to `/quotes`.
- **Quote page** (`/quote/:id`): the quote laid out like a script, speakers
  on alternating sides, swipe between quotes, favourite, edit, delete with a
  confirm.
- **Tags**: a Tag chip in the form, suggestions from tags already in use
  (most used first), shown on the quote page and in the list, found by
  search. A leading `#` is dropped and the same tag in other case is kept
  once.
- **Edit** (`/edit/:id`): the capture form, filled in. Saving keeps the id,
  when it was saved and the favourite. Closing asks first only if something
  changed.
- **Private quotes**: left out of the deck, and shown behind a Show button
  everywhere else. Face ID is not wired up yet.
- Refactors merged on Dec 30 (#13 to #17): shared storage reads and turn
  parsing, one use case per file, shared loading/error/snack bar views,
  theme tokens everywhere, immutable collections.

Plumbing already present but unused: `home_widget` (dependency added), and
the template's opt-in packages in `packages/` (`app_biometrics`,
`app_share`, `app_notifications`, `app_shortcuts`, `app_auth`, ...). Use
those before adding anything new.

## Open PRs

- **#8, #9, #10** (Dependabot): Android Gradle plugin 9.5.3, Gradle wrapper
  9.9.4, Kotlin 2.5.0. Mergeable, CI green, but CI never builds Android on a
  PR (the build job only runs on pushes to `main`), so they're untested
  together. Merge them on a branch, run
  `fvm flutter build apk --debug --flavor production --dart-define-from-file=config/production.json`,
  and merge if it builds.
- **#1** (very_good_analysis 7.0.0) and **#3** (bloc packages): conflicting
  and obsolete; `main` already has newer versions (very_good_analysis ^11,
  flutter_bloc ^9.1.4, bloc_test ^10). Close them.

Nothing is half done: every local branch is merged and there's no
uncommitted work.

## Known issues

- On Dec 30 around 18:45 UTC GitHub Actions stopped starting jobs ("recent
  account payments have failed or your spending limit needs to be
  increased"). Runs after 20:46 UTC passed, so it looks fixed; check the
  first run if anything looks stuck.
- No release signing set up yet: Android release builds need
  `android/key.properties`; iOS needs a team in Xcode. See
  `docs/releasing.md`.

## Designs

- The first design, **"Quotability design"**
  (https://claude.ai/artifact/Kjap61mcVVHWUtSbGrWYUX), is what's built. Where
  the build differs: names underlined in colour rather than filled, a Show
  button until Face ID exists, five verb chips with no custom verb, and no
  save fly-in or shuffle fan animations.
- A **polish pass** on that design (same link, "Polish pass, Dec 30" table:
  contrast fixes, Instrument Sans, new paper and danger colours, visible
  Save / Shuffle / heart buttons, spring damping 35, Face ID fallback and
  sync-error lines) was sent and then **held** by the owner. Don't apply it.
- A new approved design, **"Quotability design: sticky notes"**
  (https://claude.ai/artifact/UhXovkBe3TsqMz3shFSqcn), replaces the polish
  pass. **Hold it**: the owner said to build it only after they've reviewed
  the app and said go.

## What's left

Roughly in the order the owner would likely want them:

1. Face ID for private quotes (`app_biometrics`), with a passcode fallback.
2. Sharing: an image card and plain text (`app_share`).
3. Home screen widget with a random non-private quote (`home_widget`).
4. Daily notification with a random non-private quote (`app_notifications`).
5. Lock screen / Control Center button and Siri / Shortcuts to open capture
   (`app_shortcuts`, plus native App Intents on iOS).
6. Sign-in (Apple, Google) and sync to PocketBase, latest edit wins; the web
   app depends on this. The server isn't set up yet.
7. Export and in-app account deletion (store requirements).
8. Import (later).
9. Tag extras not built: tapping a tag to see its quotes, a tag filter in
   the list, tags on the deck card.
10. The sticky-notes redesign, once the owner says go.

## Installing to try it

From the repo on a Mac, after `fvm use && fvm flutter pub get`:

- **iPhone**: open `ios/Runner.xcworkspace`, pick a signing team for Runner,
  plug in the phone (Developer Mode on), then
  `fvm flutter run --release --flavor production --dart-define-from-file=config/production.json`.
  With a free Apple ID the app stops opening after 7 days.
- **Android**: the same command with the phone plugged in (needs Android
  Studio / the Android SDK). For a file:
  `fvm flutter build apk --debug --flavor production --dart-define-from-file=config/production.json`.
- **Web**: `fvm flutter run -d chrome --dart-define-from-file=config/production.json`,
  or `fvm flutter build web` and serve `build/web`.

The flavor and `APP_ENV` must match, or the app shows its startup error
screen.

## Next step

The owner is reviewing the app on their devices. Wait for their feedback,
fix what they find, then ask whether to start Face ID for private quotes or
the sticky-notes redesign.
