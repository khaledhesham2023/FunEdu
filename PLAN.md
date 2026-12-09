# FunEdu — Build Plan

A Duolingo-style language learning game in Flutter, with our own avatars and characters.
**You write the code. Claude mentors:** explains the concepts, gives you ordered steps and hints, then reviews your code.

---

## How we work

- **One task = one chat.** Start a new chat with: `Start Task N` (e.g. `Start Task 3`).
- Every task chat follows the same loop:
  1. **Concepts**: a short explanation of what you'll learn and why.
  2. **Steps**: ordered steps with hints (not finished code).
  3. **You build it.** Ask when you're stuck. Ask for a bigger hint before asking for the answer.
  4. **Review**: say `done` and Claude reviews your code against the task's "Done when" list.
- Tick the checkbox here when a task passes review. Commit after every task (`git commit -m "Task N: ..."`).
- Designs: put PNG exports of screens in `design/` (Claude can't open Figma links directly).

---

## Tech stack

| Concern | Choice | Why |
|---|---|---|
| State management | `flutter_bloc` (Cubit first, then Bloc) | Industry standard, testable, common in interviews |
| Navigation | `go_router` | Declarative routes, deep links, redirects for auth |
| Dependency injection | `get_it` (+ `injectable` optional) | Simple service locator, easy to mock in tests |
| Models | `freezed` + `json_serializable` | Immutable models, `copyWith`, unions, JSON |
| Backend | Firebase: Auth, Cloud Firestore, Storage, Remote Config, Analytics, Crashlytics, Cloud Messaging | Fast start, no server to run |
| Local cache | `hive_ce` | Offline lessons and progress |
| Audio | `just_audio` + `flutter_tts` | Listening exercises, sound effects |
| Animations | Implicit/explicit animations, `rive` or `lottie` for characters | Our mascot and avatars |
| Errors | `fpdart` `Either` (or a simple `Result` class) | Typed failures from repositories |
| Testing | `flutter_test`, `bloc_test`, `mocktail`, golden tests | |

## Architecture (feature-first Clean Architecture)

```
lib/
  core/            theme, router, DI, errors, widgets shared by all features
  features/
    auth/
      data/        datasources (Firebase), models (DTOs), repository impl
      domain/      entities, repository contracts, use cases
      presentation/ cubits/blocs, pages, widgets
    onboarding/
    learn/         course map (units, skills, lessons)
    lesson/        the exercise engine
    profile/
    leaderboard/
    shop/
  main.dart
```

Rule: `presentation` → `domain` ← `data`. Domain knows nothing about Flutter or Firebase.

## Firestore data model (first draft, refined in Task 9)

```
languages/{langId}                      name, flag, isActive
courses/{courseId}                      fromLang, toLang, title
courses/{courseId}/units/{unitId}       order, title, color, guideCharacterId
  .../lessons/{lessonId}                order, title, xpReward, exerciseIds[]
exercises/{exerciseId}                  type, prompt, answer, options[], audioUrl, imageUrl
characters/{characterId}                name, riveAsset, bio
users/{uid}                             name, avatar{...}, courseId, xp, gems, hearts,
                                        streak, lastActiveDate, league
users/{uid}/progress/{lessonId}         completedAt, score, mistakes[]
leagues/{weekId}/members/{uid}          xp, name, avatarSnapshot
```

---

## Phase 0 — Foundations

- [x] **Task 1 — Project setup & tooling**
  Create the Flutter project, folder structure, `analysis_options.yaml` (`very_good_analysis` or `flutter_lints` + extras), git repo, flavors plan (dev/prod).
  *Learn:* project anatomy, pubspec, lints, `const`, why structure matters.
  *Done when:* app runs on emulator, `flutter analyze` is clean, first commit made.

- [x] **Task 2 — Design system: theme, colors, typography**
  Build `AppColors`, `AppTextStyles`, `ThemeData` (light + dark), spacing constants, custom fonts.
  *Learn:* `ThemeData`, `ColorScheme`, `ThemeExtension`, `Theme.of(context)`, `MediaQuery`.
  *Done when:* a demo page shows all colors and text styles from the theme; no hard-coded colors outside `core/theme`.

- [ ] **Task 3 — Reusable widgets kit (the "chunky" 3D button and friends)**
  The Duolingo-style pressable button (shadow that shrinks on press), progress bar, option tile, top bar with hearts/streak/gems.
  *Learn:* `StatelessWidget` vs `StatefulWidget`, `GestureDetector`, `AnimatedContainer`, composition, widget keys.
  *Done when:* widgets live in `core/widgets`, accept parameters (color, enabled, onTap), and a gallery page shows every state.

- [ ] **Task 4 — Routing with go_router + app shell**
  Routes for splash, onboarding, auth, home tabs (Learn, Leaderboard, Profile, Shop). Bottom nav with `StatefulShellRoute`.
  *Learn:* declarative navigation, nested routes, path/query params, preserving tab state.
  *Done when:* you can move between all tabs and placeholder pages, back button behaves correctly.

- [ ] **Task 5 — Dependency injection & app bootstrap**
  `get_it` setup, `bootstrap()` function, environment config, `BlocObserver` for logging.
  *Learn:* service locator vs constructor injection, singletons vs factories, app startup order.
  *Done when:* `main.dart` is tiny; all services are registered in one place.

## Phase 1 — Firebase & Auth

- [ ] **Task 6 — Firebase project setup**
  Create Firebase project, `flutterfire configure`, initialize Firebase, dev/prod separation.
  *Learn:* FlutterFire CLI, `firebase_options.dart`, platform config files, what NOT to commit.
  *Done when:* app starts with Firebase initialized on Android (and iOS if available).

- [ ] **Task 7 — Auth: data & domain layers**
  `AuthRepository` contract, Firebase implementation (email/password, Google sign-in, anonymous "try first"), `UserEntity`, failures.
  *Learn:* repository pattern, abstraction, `Stream<User?>`, mapping exceptions to failures, `freezed`.
  *Done when:* repository is unit-tested with `mocktail`.

- [ ] **Task 8 — Auth: UI + Cubit + route guards**
  Sign in / sign up screens, `AuthCubit` listening to the auth stream, `go_router` redirect.
  *Learn:* Cubit states (with freezed unions), `BlocBuilder` / `BlocListener` / `BlocConsumer`, form validation, `redirect` + `refreshListenable`.
  *Done when:* logged-out users can't reach home; logging out returns to welcome screen; errors show in a snackbar.

## Phase 2 — Onboarding & Avatars

- [ ] **Task 9 — Firestore modeling & seeding content**
  Finalize the data model, write a seed script or JSON import for 1 course × 2 units × 3 lessons, Firestore security rules v1.
  *Learn:* NoSQL modeling, subcollections vs arrays, denormalization, security rules basics.
  *Done when:* content is in Firestore and rules block writes to content from clients.

- [ ] **Task 10 — Onboarding flow**
  Pick a language → why are you learning → daily goal → level. Mascot speaks in a speech bubble. Save to `users/{uid}`.
  *Learn:* `PageView`, multi-step form state in a Cubit, writing user docs, animations between steps.
  *Done when:* a new user completes onboarding once and never sees it again.

- [ ] **Task 11 — Avatar builder (our own characters)**
  Layered avatar: body, skin tone, hair, eyes, outfit, accessory. Stored as a small JSON map, rendered by stacking assets (SVG/PNG or Rive).
  *Learn:* `Stack`/`Positioned`, `flutter_svg`, `CustomPainter` (optional), modeling options as enums, rendering from data.
  *Done when:* user builds an avatar, it persists, and an `AvatarView(avatar)` widget renders it anywhere at any size.

- [ ] **Task 12 — Mascot & characters animation**
  Our guide character with states (idle, happy, sad, talking) using Rive state machines or Lottie.
  *Learn:* Rive/Lottie integration, controllers, triggering animations from state.
  *Done when:* mascot reacts to a button press (happy/sad) on a demo page.

## Phase 3 — Learning core

- [ ] **Task 13 — Course map (Learn tab)**
  The winding path of lesson nodes grouped by units, unit headers with colors, locked/current/completed states, character beside the path.
  *Learn:* `CustomScrollView` + slivers, `SliverList`, computing zig-zag offsets, `StreamBuilder` vs Bloc streams from Firestore.
  *Done when:* map loads from Firestore, shows correct node states from user progress, scrolls to current lesson.

- [ ] **Task 14 — Lesson engine: architecture**
  `LessonBloc` (events: start, answerSelected, check, continue, quit). Polymorphic `Exercise` model (freezed union). Progress bar, hearts, check button + bottom feedback sheet (correct = green, wrong = red).
  *Learn:* Bloc with events, sealed classes/unions, `switch` pattern matching, separating engine from exercise widgets.
  *Done when:* a lesson with mock exercises runs start → finish, with correct/incorrect feedback.

- [ ] **Task 15 — Exercise types I: choose & translate**
  Multiple choice (with images), "select the translation", word bank (tap words to build a sentence).
  *Learn:* reusable exercise widget interface, `Wrap`, animated movement of chips, answer normalization.
  *Done when:* all three types plug into the engine without changing `LessonBloc`.

- [ ] **Task 16 — Exercise types II: listen & speak**
  Listen and type/choose (audio from Storage or TTS), match pairs, (stretch) speaking with `speech_to_text`.
  *Learn:* `just_audio`, caching audio, permissions, `TextField` handling, timers.
  *Done when:* listening exercise plays audio at normal and slow speed.

- [ ] **Task 17 — Lesson complete: XP, sounds, celebration**
  Results screen (XP earned, accuracy, time), confetti, mascot celebrating, sound effects. Save progress to Firestore.
  *Learn:* Firestore transactions / batched writes, `FieldValue.increment`, explicit animations (`AnimationController`, `Tween`), `Hero`.
  *Done when:* finishing a lesson updates XP and unlocks the next node on the map.

## Phase 4 — Gamification

- [ ] **Task 18 — Hearts & gems economy**
  Lose a heart per mistake, refill over time, "out of hearts" modal, gems to refill.
  *Learn:* time-based logic, server timestamps vs device time, modals/bottom sheets.
  *Done when:* hearts persist and refill correctly after app restart.

- [ ] **Task 19 — Streaks & daily goal**
  Streak counter, streak freeze, daily XP goal ring, streak calendar.
  *Learn:* date handling and time zones, `CustomPainter` for the progress ring, edge cases.
  *Done when:* streak logic has unit tests for "same day / next day / missed a day / freeze used".

- [ ] **Task 20 — Leaderboard / leagues**
  Weekly league table with avatars, promotion/demotion zones. (Cloud Function for weekly reset as a stretch.)
  *Learn:* Firestore queries + indexes, `orderBy` / `limit`, pagination, (stretch) Cloud Functions.
  *Done when:* leaderboard updates live as users gain XP.

- [ ] **Task 21 — Profile & achievements**
  Profile page with avatar, stats, achievements/badges, edit avatar, friends (stretch).
  *Learn:* composing data from multiple sources, `CachedNetworkImage`, achievements as data.
  *Done when:* achievements unlock from real events (first lesson, 7-day streak, etc.).

- [ ] **Task 22 — Shop**
  Spend gems on avatar items, streak freezes, heart refills.
  *Learn:* inventory modeling, transactional purchases (prevent double spending), optimistic UI.
  *Done when:* bought items appear in the avatar builder; gems can't go negative.

## Phase 5 — Production quality

- [ ] **Task 23 — Offline support & caching**
  Cache course content and pending progress with `hive_ce`; sync when online. Firestore offline persistence.
  *Learn:* repository caching strategies, connectivity, sync conflicts.
  *Done when:* a downloaded lesson can be played in airplane mode and syncs later.

- [ ] **Task 24 — Notifications & reminders**
  Daily practice reminder (local notifications) + FCM push.
  *Learn:* `flutter_local_notifications`, FCM tokens, permissions, background handlers.
  *Done when:* reminder fires at the user's chosen time.

- [ ] **Task 25 — Localization & accessibility**
  App UI in English + Arabic (RTL!), semantics labels, text scaling.
  *Learn:* `flutter_localizations`, ARB files, `Directionality`, `Semantics`.
  *Done when:* app works in Arabic with correct RTL layout.

- [ ] **Task 26 — Testing deep-dive**
  Unit tests (use cases, cubits with `bloc_test`), widget tests for exercises, one golden test, one integration test (complete a lesson).
  *Learn:* test pyramid, mocking Firebase, `pumpWidget`, finders, goldens.
  *Done when:* `flutter test` passes and coverage report is generated.

- [ ] **Task 27 — Performance, analytics & crash reporting**
  DevTools profiling, `const` and rebuild audits, `RepaintBoundary`, Firebase Analytics events, Crashlytics, Remote Config feature flags.
  *Learn:* frame budget, rebuild tracking, isolates for heavy work.
  *Done when:* no janky frames on the course map; key events are logged.

- [ ] **Task 28 — CI/CD & release**
  GitHub Actions (analyze + test), app icons, splash screen, build signed APK/AAB, (stretch) Fastlane / Firebase App Distribution.
  *Learn:* signing, build modes, flavors, versioning.
  *Done when:* a release build installs on a real device.

---

## Stretch ideas (after Task 28)

- Stories mode: short dialogues between our characters.
- AI conversation practice with a character.
- Admin panel (Flutter web) to author lessons.
- Friend quests and challenges.
