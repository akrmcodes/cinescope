# CineScope — Project Log

Running log of completed work. Newest entries first.
Agents must append an entry after every completed task.

---

## 2026-09-07 — Align folders with doctor's MVVM sample

**Phase:** Architecture — folder alignment  
**Status:** Done

### What changed
- Feature layout now matches the sample: `data/repos` (Model), `presentation/manager` (Cubit ViewModel), `presentation/views` (`*_view.dart`)
- Renamed services to repos: `AuthRepo`, `WatchlistRepo`, `WatchedRepo`, `MoviesRepo`, `RecommendationRepo`
- Moved theme Cubit to `lib/cubits/theme_cubit/`; theme to `lib/core/theme/app_theme.dart`
- Moved bonus client from `lib/backend/` to `lib/features/recommendation/`
- Deleted leftover `logic/`, `backend/`, and `core/routing/` folders
- Updated `docs/plan.md`, Appendix A, `AGENTS.md`, and architecture Cursor rules
- `flutter analyze` — zero issues

### Notes
- Defense line: same MVVM folders as the sample (repos / manager / views). No GetIt, dartz, or named-route tables.

## 2026-09-07 — Student-friendly code simplification

**Phase:** Phase 7 — Polish for defense  
**Status:** Done

### What changed
- **Detail:** flattened to one `State`; AppBar icons only (check = Watched, bookmark = Watchlist); removed FABs and callback props
- **Home:** replaced `CustomScrollView`/slivers with `ListView` + `GridView` (`shrinkWrap`)
- **MainShell:** `BottomNavigationBar` + `_screens[index]` instead of `IndexedStack`/`NavigationBar`
- **Watchlist:** `ListTile` + poster + ⋮ menu (same layout as Watched); removed `Dismissible` swipe
- **Splash:** one 2-second delay + `BlocListener`; removed fade animation
- **BrowseCubit:** loads popular only (no `Future.wait`/dedupe)
- **ApiService:** removed empty try/rethrow blocks
- **BackendService:** removed hardcoded fallback (Staff Pick hides on error)
- **PrefsService.clear:** clears login only (keeps theme preference)
- Simplified Search, Settings, and Watched empty states
- `flutter analyze` — zero issues

### Notes
- All features still work; code is easier for students to explain in defense

## 2026-09-07 — Browse genre filters wired

**Phase:** Phase 7B — Logic Wiring  
**Status:** Done

### What changed
- Added `genreIds` to `Movie` model (parsed from TMDB `genre_ids`)
- Created `BrowseCubit` + `BrowseState` — loads popular + trending, filters by TMDB genre ID client-side
- Rewired `browse_screen.dart` to use `BrowseCubit`; chips and sort dropdown now update the grid
- Empty state shows when no movies match selected genre
- `flutter analyze` — zero issues

### Notes
- No new API endpoint — uses existing popular/trending data with TMDB genre IDs (28=Action, 35=Comedy, etc.)

## 2026-09-07 — Watched feature wired (fix detail vs watchlist confusion)

**Phase:** Phase 7B — Logic Wiring  
**Status:** Done

### What changed
- Implemented `WatchedService` (SharedPreferences JSON list), `WatchedCubit`, `WatchedState`
- Detail screen: separated icons — `check_circle` = Watched, `bookmark` = Watchlist (removed misleading `playlist_add`)
- Both toggles always visible; each updates its own list independently
- `WatchedScreen` loads and displays watched movies; remove via overflow menu
- Watchlist “Mark as Watched” menu now calls `WatchedCubit.addMovie`
- Registered `WatchedCubit` in `app.dart`
- `flutter analyze` — zero issues

### Notes
- Watchlist = Firestore; Watched = SharedPreferences — clear defense distinction

## 2026-09-07 — Detail watchlist fix + theme toggle + settings cleanup

**Phase:** Phase 7 — Creative UI Enhancement  
**Status:** Done

### What changed
- Fixed detail screen watchlist toggle — `BlocBuilder` now reacts to `WatchlistState` so icon updates after add/remove
- Added `playlist_add` icon next to bookmark on detail (AppBar + small FAB) for clear “add to watchlist” action
- Added `SettingsCubit` + `SettingsState`; theme switch persists via `PrefsService.isDarkMode`
- Added `cineScopeLightTheme` in `theme.dart`; `MaterialApp` theme driven by `SettingsCubit` in `app.dart`
- Removed TMDB attribution text from Settings screen
- `flutter analyze` — zero issues

### Notes
- Dark mode default remains `true`; preference survives app restart

## 2026-09-07 — Phase 7A Creative UI (layout first)

**Phase:** Phase 7 — Creative UI Enhancement  
**Status:** Done

### What changed
- Added Phase 7A/7B section to `docs/roadmap.md` and updated Appendix A file list
- Created `lib/app/main_shell.dart` — 5-tab `NavigationBar` + `IndexedStack` (Home, Browse, Watchlist, Watched, Settings)
- Splash/Login now navigate to `MainShell`; logout moved to Settings tab
- Refactored `HomeScreen` to tab body only (no nested Scaffold); search icon lives in shell AppBar
- Watchlist: `PopupMenuButton` per row (View Details, Remove from Watchlist, Mark as Watched stub)
- New `browse_screen.dart` — genre `FilterChip` row, sort dropdown, popular movies grid
- New `watched_screen.dart` — empty state + list row template for Phase 7B
- New `settings_screen.dart` — dark mode switch (UI stub), sign out, TMDB attribution
- `flutter analyze` — zero issues

### Notes
- Phase 7B next: theme persistence, browse client-side filters, Watched via SharedPreferences

## 2026-07-29 — Build verification (Gradle network + device noise)

**Phase:** Phase 6 — Submission Preparation  
**Status:** Done

### What changed
- Re-ran `flutter analyze` — zero issues
- Built `app-debug.apk` successfully (`flutter build apk --debug`, ~170s)
- Confirmed `flutter doctor` — all toolchains green, network resources available
- Diagnosed terminal failures: Gradle `nodename nor servname provided` = transient DNS/offline during dependency download; `package:daftar/...` logs = unrelated app on the connected phone, not CineScope

### Notes
- If `flutter run` fails with “Gradle threw an error while downloading artifacts”, retry on stable Wi‑Fi/VPN off; first build after `flutter clean` needs internet for Maven
- CineScope code and Android config are fine — no project changes required for this issue

## 2026-07-29 — Phase 6.4 Code hygiene + release fix

**Phase:** Phase 6 — Submission Preparation  
**Status:** Done

### What changed
- `flutter analyze` — zero issues across entire project
- Updated `pubspec.yaml` — proper `description` for CineScope; `name: cinescope`, `version: 1.0.0+1` verified
- Confirmed `lib/` folder structure matches `docs/plan.md` (plus `firebase_options.dart` and `prefs_service.dart` as required extras)
- Fixed `MovieDetail.fromJson` — null-safe `genres` parsing (prevents runtime crash)
- Fixed `android/app/src/main/AndroidManifest.xml` — added `INTERNET` permission for release builds; app label `CineScope`
- Marked Phase 6.4 checklist complete in `docs/roadmap.md`

### Notes
- Phase 5 fully complete — all 5.1–5.10 items and validation gate checked
- Release APKs previously lacked INTERNET in main manifest (only debug/profile had it) — now fixed

## 2026-07-29 — Phase 5.7–5.10 Search, Detail, Watchlist, navigation

**Phase:** Phase 5 — UI & Integration  
**Status:** Done

### What changed
- Replaced `search_screen.dart` stub — autofocus `TextField`, debounced `SearchCubit.search`, 2-col grid, all 5 search states, tap → Detail
- Replaced `detail_screen.dart` stub — `CustomScrollView` + pinned `SliverAppBar` backdrop, title/year/rating/runtime/genres/synopsis, bookmark FAB via `WatchlistCubit`
- Replaced `watchlist_screen.dart` stub — `loadWatchlist` on open, empty state, `Dismissible` swipe-remove with `SnackBar`, tap → Detail
- Verified 5.10 navigation flows (Splash/Login/Home/Search/Watchlist/Detail/logout stack clear) already wired from 5.4–5.6
- Detail screen loads watchlist on open so bookmark icon reflects Firestore state
- `flutter analyze` — zero issues on all three screens
- Marked Phase 5.7–5.10 and validation gate complete in `docs/roadmap.md`

### Notes
- Phase 5 complete — ready for Phase 6 (submission prep)
- Defense tip: explain debounce in `SearchCubit`, `Dismissible` for swipe-remove, `SliverAppBar` for hero backdrop

## 2026-07-29 — Phase 5.4–5.6 Splash, Login, Home screens

**Phase:** Phase 5 — UI & Integration  
**Status:** Done

### What changed
- Created `splash_screen.dart` — fade-in logo, `checkAuth()`, 2s delay, `BlocListener` navigation
- Created `login_screen.dart` — Google Sign-In card, loading spinner, error `SnackBar`
- Created `home_screen.dart` — Staff Pick, trending list, popular grid, AppBar actions, logout flow
- Updated `app.dart` — `home: SplashScreen()` (removed placeholder)
- Added minimal `search_screen.dart`, `watchlist_screen.dart`, `detail_screen.dart` stubs for navigation
- `WatchlistCubit` uses `_activeUserId` fallback from Firebase after sign-in

### Notes
- Search/Watchlist/Detail stubs will be fully built in Phases 5.7–5.9
- Next: Phase 5.7 — Search screen implementation

## 2026-07-29 — Phase 5.1–5.3 theme, app entry, core widgets

**Phase:** Phase 5 — UI & Integration  
**Status:** Done

### What changed
- Created `lib/app/theme.dart` — dark theme with Amber `#F5A623`, charcoal `#121212`, surface `#1E1E1E`
- Created `lib/app/app.dart` — `MultiBlocProvider` (all 6 Cubits) + `MaterialApp` + `cineScopeTheme`
- Updated `lib/main.dart` — Firebase init + `runApp(const CineScopeApp())`
- Created `movie_card.dart`, `loading_indicator.dart`, `error_view.dart` in `lib/core/widgets/`
- Marked Phase 5.1–5.3 checklist items complete in `docs/roadmap.md`

### Notes
- Temporary `_AppHomePlaceholder` in `app.dart` until Splash screen (Phase 5.4)
- `WatchlistCubit` uses `FirebaseAuth.instance.currentUser?.uid` at app start
- Next: Phase 5.4 — Splash screen + auth navigation

## 2026-07-29 — Phase 4.6 RecommendationCubit + validation gate

**Phase:** Phase 4 — State Management  
**Status:** Done

### What changed
- Created `recommendation_state.dart` — `RecommendationInitial`, `RecommendationLoaded`, `RecommendationError`
- Created `recommendation_cubit.dart` — `fetchRecommendation()` via `BackendService`
- Marked Phase 4.6 and Phase 4 Validation Gate complete in `docs/roadmap.md`
- Verified all 6 Cubits (12 files) compile; `flutter analyze` — zero issues

### Notes
- `BackendService` fallback ensures `RecommendationLoaded` in most cases; `RecommendationError` covers unexpected failures
- **Phase 4 gate passed.** Next: Phase 5 — theme, screens, and navigation wiring

## 2026-07-29 — Phase 4.3–4.5 Home, Search, Detail Cubits

**Phase:** Phase 4 — State Management  
**Status:** Done

### What changed
- Created `home_state.dart` + `home_cubit.dart` — parallel `getTrending()` + `getPopular()` → `HomeLoaded`
- Created `search_state.dart` + `search_cubit.dart` — 500ms debounce, `SearchEmpty` when no results
- Created `detail_state.dart` + `detail_cubit.dart` — `fetchDetail(id)` → `DetailLoaded` / `DetailError`
- Marked Phase 4.3, 4.4, 4.5 checklist items complete in `docs/roadmap.md`

### Notes
- `SearchCubit.close()` cancels the debounce timer to prevent leaks
- Next: Phase 4.6 — `RecommendationCubit` (bonus), then Phase 4 validation gate

## 2026-07-29 — Phase 4.1 & 4.2 Auth and Watchlist Cubits

**Phase:** Phase 4 — State Management  
**Status:** Done

### What changed
- Created `auth_state.dart` + `auth_cubit.dart` — tri-state auth flow with `PrefsService` integration
- Created `watchlist_state.dart` + `watchlist_cubit.dart` — Firestore load/add/remove + `isInWatchlist()`
- Marked Phase 4.1 and 4.2 checklist items complete in `docs/roadmap.md`

### Notes
- `checkAuth()` requires both `currentUser` and `isLoggedIn` prefs to emit `Authenticated`
- `loadWatchlist()` uses `.first` on the Firestore stream snapshot
- Next: Phase 4.3–4.6 — Home, Search, Detail, Recommendation Cubits

## 2026-07-29 — Phase 3 complete (data layer + validation gate)

**Phase:** Phase 3 — Data Layer  
**Status:** Done

### What changed
- Created `lib/core/services/prefs_service.dart` — `isLoggedIn`, `isDarkMode`, `clear()`
- Created `lib/features/movies/data/movie_repository.dart` — delegates 4 TMDB calls to `ApiService`
- Created `lib/backend/data/backend_service.dart` — `GET /api/recommendation` with Inception fallback
- Marked Phase 3.6–3.8 and Phase 3 Validation Gate complete in `docs/roadmap.md`
- `flutter analyze` — zero issues across full data layer

### Notes
- Fallback recommendation matches `server/data.json` when Render is sleeping
- **Phase 3 gate passed.** Next: Phase 4 — Cubits (Auth, Watchlist, Home, Search, Detail, Recommendation)

## 2026-07-29 — Phase 3.3–3.5 API, Auth, Watchlist services

**Phase:** Phase 3 — Data Layer  
**Status:** Done

### What changed
- Created `lib/core/services/api_service.dart` — Dio + `api_key` interceptor, 4 TMDB endpoints
- Created `lib/features/auth/data/auth_service.dart` — Google Sign-In + Firebase Auth (`signInWithGoogle`, `signOut`, `currentUser`)
- Created `lib/features/watchlist/data/watchlist_service.dart` — Firestore watchlist add/remove/stream
- Auth uses `google_sign_in` 7.x API (`initialize` + `authenticate`) per Firebase docs
- Marked Phase 3.3, 3.4, 3.5 checklist items complete in `docs/roadmap.md`

### Notes
- `AuthService` maps roadmap’s `GoogleSignIn().signIn()` to `GoogleSignIn.instance.authenticate()` (v7 breaking change)
- Next: Phase 3.6 — `PrefsService`, then 3.7 `MovieRepository`, 3.8 `BackendService`

## 2026-07-29 — Phase 3.1 & 3.2 movie models

**Phase:** Phase 3 — Data Layer  
**Status:** Done

### What changed
- Created `lib/features/movies/data/models/movie.dart` — `Movie` with `fromJson`, `toJson`, `Equatable`
- Created `lib/features/movies/data/models/movie_detail.dart` — `MovieDetail` with `fromJson`, `Equatable`
- TMDB field mapping per roadmap (`poster_path`, `vote_average`, `genres`, etc.)
- Marked Phase 3.1 and 3.2 checklist items complete in `docs/roadmap.md`

### Notes
- `Movie.toJson()` uses TMDB-style keys so `WatchlistService` can round-trip via `Movie.fromJson()`
- Next: Phase 3.3 — `ApiService` (Dio + 4 TMDB endpoints)

## 2026-07-29 — Phase 2 complete (Render deploy + validation gate)

**Phase:** Phase 2 — Bonus Backend  
**Status:** Done

### What changed
- Added `backendBaseUrl` to `lib/core/services/api_constants.dart` → `https://cinescope-backend-ya4b.onrender.com`
- Verified live endpoints (HTTP 200): `/` status JSON and `/api/recommendation` with Inception data
- Marked Phase 2.3 checklist and Phase 2 Validation Gate complete in `docs/roadmap.md`

### Notes
- Render free tier may sleep ~15 min; first request after sleep can take ~30s — open URL before defense
- **+3 bonus marks secured.** Next: Phase 3 — data layer (models, ApiService, Auth, Watchlist, Prefs)

## 2026-07-29 — Phase 2.1 bonus backend files

**Phase:** Phase 2 — Bonus Backend  
**Status:** Done

### What changed
- Created `server/package.json` — Express 4.x, `npm start` → `node index.js`
- Created `server/data.json` — static Inception staff-pick recommendation
- Created `server/index.js` — `GET /` status JSON, `GET /api/recommendation` returns `data.json`
- Ran `npm install` (0 vulnerabilities); local smoke test passed both endpoints
- Marked Phase 2.1 checklist items complete in `docs/roadmap.md`

### Notes
- Next: Phase 2.3 — deploy `server/` to Render and add `backendBaseUrl` to `api_constants.dart`

## 2026-07-29 — flutter analyze: zero issues

**Phase:** Phase 1 — Code hygiene  
**Status:** Done

### What changed
- Replaced broken default `lib/main.dart` (corrupted `ColorScheme` / `MainAxisAlignment` references) with minimal valid `CineScopeApp` placeholder
- Excluded `build/**` in `analysis_options.yaml` so Firebase `SourcePackages` artifacts are not analyzed
- Removed obsolete `test/widget_test.dart` (counter demo; per roadmap Phase 1.1)

### Notes
- `flutter analyze` now reports **No issues found**
- Full `main.dart` + Firebase init comes in Phase 5 (`lib/app/app.dart`)

## 2026-07-29 — Phase 1 complete (Firebase + validation gate)

**Phase:** Phase 1 — Project Initialization  
**Status:** Done

### What changed
- Verified `lib/firebase_options.dart` (Android) and `android/app/google-services.json` — package `com.cinescope.cinescope`, project `cinescope-f8860`
- Confirmed Google Services Gradle plugin in `android/settings.gradle.kts` (v4.4.4) and `android/app/build.gradle.kts`
- Marked Phase 1.5, 1.6, and Phase 1 Validation Gate items complete in `docs/roadmap.md`
- `flutter pub get` and `dart analyze lib`: zero errors

### Notes
- `flutterfire configure` with all platforms failed on macOS (`xcodeproj` Ruby gem missing); **Android-only** via `flutterfire configure --platforms=android` succeeded — correct for this course target
- Firestore rules deployed for `users/{userId}/watchlist/{movieId}` (auth + uid match)
- Debug SHA-1 in Firebase matches `google-services.json` certificate hash
- **Phase 1 gate passed.** Next: Phase 2 — Express bonus backend on Render

## 2026-07-29 — Phase 1.4 TMDB API constants

**Phase:** Phase 1 — Project Initialization  
**Status:** Done

### What changed
- Created `lib/core/services/api_constants.dart` with TMDB `baseUrl`, `apiKey`, `imageBase`, `posterSize`, and `backdropSize`
- Used API Key (v3 auth) from TMDB developer settings
- Marked all Phase 1.4 checklist items complete in `docs/roadmap.md`

### Notes
- `ApiService` (Phase 3) will read these constants for Dio requests and image URLs
- `backendBaseUrl` is added later in Phase 2 after Render deploy
- Next: Phase 1.5 — Firebase project setup and `flutterfire configure`

## 2026-07-29 — Phase 1.3 dependency installation verified

**Phase:** Phase 1 — Project Initialization  
**Status:** Done

### What changed
- Verified all 9 course dependencies in `pubspec.yaml` resolve with `flutter pub get` (zero errors)
- Confirmed locked versions: `flutter_bloc` 9.1.1, `dio` 5.11.0, `firebase_core` 4.12.1, `firebase_auth` 6.5.6, `cloud_firestore` 6.7.1, `google_sign_in` 7.2.0, `shared_preferences` 2.5.5, `cached_network_image` 3.4.1, `equatable` 2.1.0
- Updated `docs/roadmap.md` and `docs/plan.md` with verified caret versions (`dio`, `cloud_firestore`, `shared_preferences` minor bumps)
- Marked Phase 1.3 checklist items complete in `docs/roadmap.md`

### Notes
- `flutter pub outdated`: all direct dependencies up-to-date; only transitive dev tools show newer incompatible versions (safe to ignore)
- `dart analyze lib`: no issues
- Next: Phase 1.4 — TMDB API key in `api_constants.dart`

## 2026-07-29 — Phase 1.2 feature-based folder architecture

**Phase:** Phase 1 — Project Initialization  
**Status:** Done

### What changed
- Created full MVVM + feature-based folder tree under `lib/` per `docs/roadmap.md`
- Added `lib/app/`, `lib/core/{services,widgets}/`, `lib/features/{auth,watchlist,movies}/`, `lib/backend/{data,logic}/`
- Movies feature includes `data/models/` and `logic/{home,search,detail}/` subfolders
- Added `.gitkeep` in each new directory so Git tracks the empty structure for the team
- Marked all Phase 1.2 checklist items complete in `docs/roadmap.md`

### Notes
- Next: Phase 1.3 — add dependencies to `pubspec.yaml` and run `flutter pub get`

## 2026-07-29 — Cursor AI rules & project agent setup

**Phase:** Project tooling / Phase 0  
**Status:** Done

### What changed
- Added `.cursor/rules/` with modular `.mdc` rules (Cursor Project Rules format)
- Always-on: project identity, simplicity-for-students, mandatory project log
- Scoped: architecture, Dart/Flutter, Cubit patterns, UI/theme, Express backend, plan/roadmap
- Added root `AGENTS.md` for portable agent instructions
- Created this `docs/project_log.md` as the permanent task history

### Notes
- Rules emphasize simplicity so all 3 students can defend the code
- Next: execute Phase 1 from `docs/roadmap.md` (folders, packages, Firebase, TMDB key)
