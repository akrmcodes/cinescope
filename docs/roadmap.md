# CineScope — Execution Roadmap

> **Source Document:** `plan.md`  
> **Date:** July 29, 2026  
> **Scope:** From `flutter create` to final academic submission  
> **App:** ONE application — CineScope (Movie Discovery)  
> **Marks:** 20/20 + 3 Bonus

---

## Roadmap Overview

```
Phase 1 ──▶ Phase 2 ──▶ Phase 3 ──▶ Phase 4 ──▶ Phase 5 ──▶ Phase 6
Project      Bonus       Data        State        UI &        Submission
Setup &      Backend     Layer       Management   Integration Preparation
Firebase     (5 min)     (Models,    (Cubits)     (Screens)
                         Dio, SP)
```

### Phase Dependency Chain

| Phase | Depends On | Delivers |
|---|---|---|
| **1** | None | Runnable project, packages, Firebase configured |
| **2** | Phase 1 | Deployed backend on Render (+3 bonus secured) |
| **3** | Phase 1 | Models, ApiService, Firestore service, SharedPreferences |
| **4** | Phase 3 | All 5 Cubits with states |
| **5** | Phase 4 | All 6 screens, fully functional app |
| **6** | Phase 5 | Tested, documented, submission-ready project |

---

## Phase 1: Project Initialization & Firebase Setup

**Goal:** Create a clean Flutter project with the correct folder architecture, all dependencies installed, and Firebase fully configured.

**Prerequisites:** None

### Task Checklist

**1.1 Flutter Project Creation**

- [x] Run `flutter doctor` and confirm Flutter SDK is on the stable channel
- [x] Run `flutter create --org com.cinescope cinescope` to scaffold the project
- [x] Open the project in your IDE and confirm it compiles with `flutter run`
- [x] Delete the default contents of `lib/main.dart` (will be rewritten)
- [x] Delete `test/widget_test.dart`

**1.2 Feature-Based Folder Architecture**

Create the full folder structure:

- [x] Create `lib/app/`
- [x] Create `lib/core/services/`
- [x] Create `lib/core/widgets/`
- [x] Create `lib/features/auth/data/`
- [x] Create `lib/features/auth/logic/`
- [x] Create `lib/features/auth/presentation/`
- [x] Create `lib/features/watchlist/data/`
- [x] Create `lib/features/watchlist/logic/`
- [x] Create `lib/features/watchlist/presentation/`
- [x] Create `lib/features/movies/data/models/`
- [x] Create `lib/features/movies/logic/home/`
- [x] Create `lib/features/movies/logic/search/`
- [x] Create `lib/features/movies/logic/detail/`
- [x] Create `lib/features/movies/presentation/`
- [x] Create `lib/backend/data/`
- [x] Create `lib/backend/logic/`

Terminal shortcut:

```bash
mkdir -p lib/app
mkdir -p lib/core/{services,widgets}
mkdir -p lib/features/auth/{data,logic,presentation}
mkdir -p lib/features/watchlist/{data,logic,presentation}
mkdir -p lib/features/movies/data/models
mkdir -p lib/features/movies/logic/{home,search,detail}
mkdir -p lib/features/movies/presentation
mkdir -p lib/backend/{data,logic}
```

**1.3 Dependency Installation**

Add to `pubspec.yaml` under `dependencies:`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_bloc: ^9.1.1
  dio: ^5.11.0
  firebase_core: ^4.12.1
  firebase_auth: ^6.5.6
  cloud_firestore: ^6.7.1
  google_sign_in: ^7.2.0
  shared_preferences: ^2.5.5
  cached_network_image: ^3.4.1
  equatable: ^2.1.0
```

- [x] Add all 9 dependencies to `pubspec.yaml`
- [x] Run `flutter pub get` and confirm zero errors

**1.4 TMDB API Key Registration**

- [x] Create a free account at [themoviedb.org](https://www.themoviedb.org/)
- [x] Navigate to **Settings → API** → Request a Developer API key
- [x] Use "Educational / Student Project" as the use case
- [x] Copy the **API Key (v3 auth)** string
- [x] Create `lib/core/services/api_constants.dart` with constants:
  - `baseUrl = 'https://api.themoviedb.org/3'`
  - `apiKey = 'YOUR_KEY_HERE'`
  - `imageBase = 'https://image.tmdb.org/t/p/'`
  - `posterSize = 'w500'`
  - `backdropSize = 'w780'`

**1.5 Firebase Project & Configuration**

- [x] Go to [console.firebase.google.com](https://console.firebase.google.com/) → Create new project **CineScope**
- [x] Register an **Android** app with package name `com.cinescope.cinescope`
- [x] Download `google-services.json` → place in `android/app/`
- [x] Add the Google Services Gradle plugin per Firebase docs
- [x] Enable **Authentication → Sign-in method → Google**
- [x] Enable **Cloud Firestore** → Create database in **test mode** (we'll add rules later)
- [x] Install FlutterFire CLI:
  ```bash
  dart pub global activate flutterfire_cli
  flutterfire configure
  ```
- [x] Confirm `firebase_options.dart` was generated in `lib/`

**1.6 Firestore Security Rules**

- [x] In Firebase Console → Firestore → Rules, set:
  ```
  rules_version = '2';
  service cloud.firestore {
    match /databases/{database}/documents {
      match /users/{userId}/watchlist/{movieId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
  }
  ```

### Phase 1 Validation Gate ✓

- [x] `flutter pub get` completes with zero errors
- [x] Full folder structure exists under `lib/`
- [x] `api_constants.dart` contains valid TMDB API key
- [x] `google-services.json` is in `android/app/`
- [x] `firebase_options.dart` was auto-generated
- [x] Google Sign-In is enabled in Firebase Console
- [x] Cloud Firestore is enabled in Firebase Console
- [x] Firestore security rules are deployed

---

## Phase 2: The Bonus Backend (+3 Marks)

**Goal:** Build and deploy an ultra-simple backend in ~5 minutes to guarantee the +3 bonus marks. We do this early so it's done and forgotten.

**Prerequisites:** Phase 1 (project exists)

### Task Checklist

**2.1 Create the Backend Files**

Create a new folder **outside** the Flutter project (or inside a `server/` folder at root):

```
server/
├── package.json
├── index.js
└── data.json
```

- [x] Create `server/package.json`:

```json
{
  "name": "cinescope-backend",
  "version": "1.0.0",
  "main": "index.js",
  "scripts": {
    "start": "node index.js"
  },
  "dependencies": {
    "express": "^4.21.0"
  }
}
```

- [x] Create `server/data.json`:

```json
{
  "recommendation": {
    "title": "Inception",
    "reason": "A mind-bending masterpiece by Christopher Nolan.",
    "movieId": 27205,
    "posterPath": "/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg",
    "rating": 8.4
  }
}
```

- [x] Create `server/index.js`:

```javascript
const express = require('express');
const data = require('./data.json');

const app = express();
const PORT = process.env.PORT || 3000;

app.get('/api/recommendation', (req, res) => {
  res.json(data);
});

app.get('/', (req, res) => {
  res.json({ status: 'CineScope Backend is running' });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
```

**2.2 Test Locally (Optional)**

```bash
cd server
npm install
npm start
# Visit http://localhost:3000/api/recommendation in browser
```

**2.3 Deploy to Render (Free)**

- [x] Push the `server/` folder to a GitHub repository (can be the same repo or a new one)
- [x] Go to [render.com](https://render.com) → Sign up with GitHub
- [x] Click **New → Web Service**
- [x] Connect your GitHub repository
- [x] Set:
  - **Name:** `cinescope-backend`
  - **Root Directory:** `server` (if in a subfolder)
  - **Build Command:** `npm install`
  - **Start Command:** `npm start`
  - **Instance Type:** Free
- [x] Click **Deploy**
- [x] Wait ~2 minutes for deployment
- [x] Copy the live URL (e.g., `https://cinescope-backend.onrender.com`)
- [x] Test: Visit `https://cinescope-backend.onrender.com/api/recommendation` in browser
- [x] Add the backend URL to `api_constants.dart`:
  - `backendBaseUrl = 'https://cinescope-backend-ya4b.onrender.com'`

### Phase 2 Validation Gate ✓

- [x] `https://cinescope-backend-ya4b.onrender.com/api/recommendation` returns JSON in the browser
- [x] Backend URL is saved in `api_constants.dart`
- [x] **+3 Bonus marks are now secured**

> **Note:** Render free tier sleeps after 15 minutes of inactivity. First request after sleep takes ~30 seconds. This is fine for a demo — just open the URL before starting your defense.

---

## Phase 3: Data Layer Implementation

**Goal:** Build all models, the Dio-based API service, the Firestore watchlist service, the SharedPreferences helper, and the movie repository.

**Prerequisites:** Phase 1 (dependencies, API key, Firebase configured)

### Task Checklist

**3.1 Movie Model**

- [x] Create `lib/features/movies/data/models/movie.dart`
- [x] Define class `Movie` with fields:
  - `id` (`int`)
  - `title` (`String`)
  - `posterPath` (`String`)
  - `rating` (`double`)
  - `releaseDate` (`String`)
  - `overview` (`String`)
- [x] Implement factory `Movie.fromJson(Map<String, dynamic> json)`:
  - `id` ← `json['id']`
  - `title` ← `json['title']`
  - `posterPath` ← `json['poster_path'] ?? ''`
  - `rating` ← `(json['vote_average'] ?? 0).toDouble()`
  - `releaseDate` ← `json['release_date'] ?? 'Unknown'`
  - `overview` ← `json['overview'] ?? ''`
- [x] Implement `Map<String, dynamic> toJson()` (needed for Firestore storage)
- [x] Extend `Equatable` and override `props`

**3.2 MovieDetail Model**

- [x] Create `lib/features/movies/data/models/movie_detail.dart`
- [x] Define class `MovieDetail` with fields:
  - `id` (`int`)
  - `title` (`String`)
  - `overview` (`String`)
  - `posterPath` (`String`)
  - `backdropPath` (`String`)
  - `rating` (`double`)
  - `releaseDate` (`String`)
  - `runtime` (`int`)
  - `genres` (`List<String>`)
- [x] Implement factory `MovieDetail.fromJson(Map<String, dynamic> json)`:
  - `runtime` ← `json['runtime'] ?? 0`
  - `genres` ← `(json['genres'] as List).map((g) => g['name'] as String).toList()`
  - `backdropPath` ← `json['backdrop_path'] ?? json['poster_path'] ?? ''`
- [x] Extend `Equatable` and override `props`

**3.3 API Service (Dio)**

- [x] Create `lib/core/services/api_service.dart`
- [x] Create a `Dio` instance with `BaseOptions(baseUrl: ApiConstants.baseUrl)`
- [x] Add an interceptor that appends `api_key` query parameter to every request
- [x] Implement 4 methods (one per required endpoint):

| Method | HTTP Call | Returns |
|---|---|---|
| `getTrending()` | `GET /trending/movie/week` | `Future<List<Movie>>` |
| `getPopular({int page = 1})` | `GET /movie/popular?page=` | `Future<List<Movie>>` |
| `searchMovies(String query)` | `GET /search/movie?query=` | `Future<List<Movie>>` |
| `getMovieDetail(int id)` | `GET /movie/{id}` | `Future<MovieDetail>` |

- [x] Each method: parse `response.data['results']` (or `response.data` for detail), map through `Movie.fromJson()` or `MovieDetail.fromJson()`
- [x] Add `try/catch` with `DioException` handling in every method

**3.4 Auth Service (Firebase)**

- [x] Create `lib/features/auth/data/auth_service.dart`
- [x] Define class `AuthService`
- [x] Implement `Future<User?> signInWithGoogle()`:
  - Trigger `GoogleSignIn().signIn()`
  - Get `GoogleSignInAuthentication`
  - Create `OAuthCredential`
  - Call `FirebaseAuth.instance.signInWithCredential(credential)`
  - Return the `User`
- [x] Implement `Future<void> signOut()`:
  - Call `GoogleSignIn().signOut()`
  - Call `FirebaseAuth.instance.signOut()`
- [x] Implement `User? get currentUser` → returns `FirebaseAuth.instance.currentUser`

**3.5 Watchlist Service (Firestore)**

- [x] Create `lib/features/watchlist/data/watchlist_service.dart`
- [x] Define class `WatchlistService`
- [x] Reference: `FirebaseFirestore.instance.collection('users').doc(userId).collection('watchlist')`
- [x] Implement `Future<void> addMovie(String userId, Movie movie)`:
  - Call `.doc(movie.id.toString()).set(movie.toJson())`
  - Add `addedAt: FieldValue.serverTimestamp()` to the data
- [x] Implement `Future<void> removeMovie(String userId, int movieId)`:
  - Call `.doc(movieId.toString()).delete()`
- [x] Implement `Stream<List<Movie>> getWatchlist(String userId)`:
  - Return `.snapshots().map(...)` → parse each doc to `Movie.fromJson()`
  - OR use `Future<List<Movie>> getWatchlist(...)` with `.get()` if simpler

**3.6 SharedPreferences Helper**

- [x] Create `lib/core/services/prefs_service.dart`
- [x] Define class `PrefsService`
- [x] Implement `Future<void> setLoggedIn(bool value)` → saves `isLoggedIn` key
- [x] Implement `Future<bool> isLoggedIn()` → reads `isLoggedIn` key (default: `false`)
- [x] Implement `Future<void> setDarkMode(bool value)` → saves `isDarkMode` key
- [x] Implement `Future<bool> isDarkMode()` → reads `isDarkMode` key (default: `true`)
- [x] Implement `Future<void> clear()` → clears all stored preferences (used on sign-out)

**3.7 Movie Repository**

- [x] Create `lib/features/movies/data/movie_repository.dart`
- [x] Constructor takes `ApiService` as parameter
- [x] Delegates all 4 API calls to `ApiService`

**3.8 Backend Service (Bonus)**

- [x] Create `lib/backend/data/backend_service.dart`
- [x] Create a `Dio` instance with `BaseOptions(baseUrl: ApiConstants.backendBaseUrl)`
- [x] Implement `Future<Map<String, dynamic>> getRecommendation()`:
  - `GET /api/recommendation`
  - Return `response.data['recommendation']`
  - Wrap in `try/catch` — if backend is sleeping, return a hardcoded fallback

### Phase 3 Validation Gate ✓

- [x] `Movie` and `MovieDetail` models compile with correct `fromJson()` factories
- [x] `ApiService` compiles with all 4 methods and correct return types
- [x] `AuthService` compiles with `signInWithGoogle()` and `signOut()`
- [x] `WatchlistService` compiles with add, remove, and get methods
- [x] `PrefsService` compiles with login status and theme preference methods
- [x] `MovieRepository` compiles and delegates to `ApiService`
- [x] `BackendService` compiles with `getRecommendation()`
- [x] No import errors across the data layer

---

## Phase 4: State Management (Cubits)

**Goal:** Build all Cubits following the tri-state pattern (Initial → Loading → Loaded/Error), connecting each to the data layer.

**Prerequisites:** Phase 3 (all services and models)

### Task Checklist

**4.1 AuthCubit**

- [x] Create `lib/features/auth/logic/auth_state.dart`
  - States: `AuthInitial`, `AuthLoading`, `Authenticated(User user)`, `Unauthenticated`, `AuthError(String message)`
- [x] Create `lib/features/auth/logic/auth_cubit.dart`
  - Constructor takes `AuthService` and `PrefsService`
  - `checkAuth()` → check `currentUser` + SharedPreferences → emit `Authenticated` or `Unauthenticated`
  - `signInWithGoogle()` → emit `AuthLoading` → call service → save `isLoggedIn=true` to SharedPreferences → emit `Authenticated` or `AuthError`
  - `signOut()` → call service → clear SharedPreferences → emit `Unauthenticated`

**4.2 WatchlistCubit**

- [x] Create `lib/features/watchlist/logic/watchlist_state.dart`
  - States: `WatchlistInitial`, `WatchlistLoaded(List<Movie> movies)`, `WatchlistError(String message)`
- [x] Create `lib/features/watchlist/logic/watchlist_cubit.dart`
  - Constructor takes `WatchlistService` and the current `userId`
  - `loadWatchlist()` → fetch from Firestore → emit `WatchlistLoaded`
  - `addMovie(Movie movie)` → add to Firestore → reload list → emit `WatchlistLoaded`
  - `removeMovie(int movieId)` → remove from Firestore → reload list → emit `WatchlistLoaded`
  - `isInWatchlist(int movieId)` → returns `bool`

**4.3 HomeCubit**

- [x] Create `lib/features/movies/logic/home/home_state.dart`
  - States: `HomeInitial`, `HomeLoading`, `HomeLoaded(List<Movie> trending, List<Movie> popular)`, `HomeError(String message)`
- [x] Create `lib/features/movies/logic/home/home_cubit.dart`
  - Constructor takes `MovieRepository`
  - `fetchHomeData()` → emit `HomeLoading` → call `getTrending()` and `getPopular()` → emit `HomeLoaded`

**4.4 SearchCubit**

- [x] Create `lib/features/movies/logic/search/search_state.dart`
  - States: `SearchInitial`, `SearchLoading`, `SearchLoaded(List<Movie> results)`, `SearchEmpty`, `SearchError(String message)`
- [x] Create `lib/features/movies/logic/search/search_cubit.dart`
  - Constructor takes `MovieRepository`
  - Declare `Timer? _debounceTimer`
  - `search(String query)`:
    - Cancel existing timer
    - If query empty → emit `SearchInitial`
    - Start 500ms timer → emit `SearchLoading` → call `searchMovies(query)` → emit `SearchLoaded` or `SearchEmpty`
  - Override `close()` to cancel timer

**4.5 DetailCubit**

- [x] Create `lib/features/movies/logic/detail/detail_state.dart`
  - States: `DetailInitial`, `DetailLoading`, `DetailLoaded(MovieDetail detail)`, `DetailError(String message)`
- [x] Create `lib/features/movies/logic/detail/detail_cubit.dart`
  - Constructor takes `MovieRepository`
  - `fetchDetail(int id)` → emit `DetailLoading` → call `getMovieDetail(id)` → emit `DetailLoaded` or `DetailError`

**4.6 RecommendationCubit (Bonus)**

- [x] Create `lib/backend/logic/recommendation_state.dart`
  - States: `RecommendationInitial`, `RecommendationLoaded(Map<String, dynamic> data)`, `RecommendationError`
- [x] Create `lib/backend/logic/recommendation_cubit.dart`
  - Constructor takes `BackendService`
  - `fetchRecommendation()` → call `getRecommendation()` → emit `RecommendationLoaded` or `RecommendationError`

### Phase 4 Validation Gate ✓

- [x] All 12 files compile (6 Cubits × 2 files: `_cubit.dart` + `_state.dart`)
- [x] Every state class extends `Equatable`
- [x] `AuthCubit` uses both `AuthService` and `PrefsService`
- [x] `WatchlistCubit` uses `WatchlistService` with Firestore
- [x] `SearchCubit` has debounce logic with `Timer`
- [x] No circular imports between layers

---

## Phase 5: UI & Integration (Screens)

**Goal:** Build all screens, wire them to Cubits, and complete the fully functional application.

**Prerequisites:** Phase 4 (all Cubits implemented)

### Task Checklist

**5.1 Theme Configuration**

- [x] Create `lib/app/theme.dart`
- [x] Define `ThemeData` with `Brightness.dark`
- [x] Set colors: Primary = Amber `#F5A623`, Background = Charcoal `#121212`, Surface = Dark Gray `#1E1E1E`
- [x] Set text colors: Primary = `#F5F5F5`, Secondary = `#9E9E9E`

**5.2 App Entry Point**

- [x] Create `lib/app/app.dart`
  - `MultiBlocProvider` providing all Cubits
  - `MaterialApp` with theme and home screen
  - Navigation using `Navigator.push` / `Navigator.pushNamed` (simple approach)
- [x] Create `lib/main.dart`
  - `WidgetsFlutterBinding.ensureInitialized()`
  - `await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)`
  - `runApp(const CineScopeApp())`

**5.3 Reusable Widgets**

- [x] Create `lib/core/widgets/movie_card.dart`:
  - `GestureDetector` + `ClipRRect` + `CachedNetworkImage`
  - Shows poster, title overlay, rating badge
  - `onTap` callback for navigation
- [x] Create `lib/core/widgets/loading_indicator.dart`:
  - `Center` + `CircularProgressIndicator`
- [x] Create `lib/core/widgets/error_view.dart`:
  - `Center` + `Column`: error icon, message text, Retry button
  - Accepts `String message` and `VoidCallback onRetry`

**5.4 Splash Screen**

- [x] Create `lib/features/auth/presentation/splash_screen.dart`
- [x] Center the app name with a simple fade-in (`AnimatedOpacity`)
- [x] In `initState`: call `AuthCubit.checkAuth()`
- [x] After 2-second delay: navigate to Login or Home based on auth state
- [x] Use `BlocListener<AuthCubit, AuthState>` for navigation

**5.5 Login Screen**

- [x] Create `lib/features/auth/presentation/login_screen.dart`
- [x] Layout: Centered card with app name "CineScope", tagline, and "Sign in with Google" button
- [x] Wire button to `AuthCubit.signInWithGoogle()`
- [x] `BlocListener`: on `Authenticated` → navigate to Home
- [x] Show `CircularProgressIndicator` during `AuthLoading`
- [x] Show `SnackBar` on `AuthError`

**5.6 Home Screen**

- [x] Create `lib/features/movies/presentation/home_screen.dart`
- [x] AppBar: "CineScope" title, Search icon, Watchlist icon, Logout icon
- [x] In `initState`: trigger `HomeCubit.fetchHomeData()` + `RecommendationCubit.fetchRecommendation()`
- [x] **Section: Staff Pick (Bonus Backend)**
  - Small card at top showing the backend recommendation
  - Use `BlocBuilder<RecommendationCubit, RecommendationState>`
  - If error/loading → just hide the section (don't break the app)
- [x] **Section: Trending This Week**
  - Header text + horizontal `ListView.builder`
  - Each item is a `MovieCard` → on tap navigate to Detail screen
- [x] **Section: Popular Movies**
  - Header text + `GridView.builder` (2 columns)
  - Each item is a `MovieCard` → on tap navigate to Detail screen
- [x] Use `BlocBuilder<HomeCubit, HomeState>`:
  - `HomeLoading` → `LoadingIndicator`
  - `HomeLoaded` → show sections
  - `HomeError` → `ErrorView` with retry
- [x] Logout icon → `AuthCubit.signOut()` → navigate to Login

**5.7 Search Screen**

- [x] Create `lib/features/movies/presentation/search_screen.dart`
- [x] AppBar with back button and "Search" title
- [x] `TextField` with hint "Search for movies...", `autofocus: true`
- [x] `onChanged` → `SearchCubit.search(query)`
- [x] Use `BlocBuilder<SearchCubit, SearchState>`:
  - `SearchInitial` → centered text: "Search for your favorite movies"
  - `SearchLoading` → `LoadingIndicator`
  - `SearchLoaded` → `GridView.builder` (2 columns) of `MovieCard` widgets
  - `SearchEmpty` → "No movies found"
  - `SearchError` → `ErrorView`
- [x] Each result card → navigate to Detail screen on tap

**5.8 Detail Screen**

- [x] Create `lib/features/movies/presentation/detail_screen.dart`
- [x] Receive `movieId` as a constructor parameter
- [x] In `initState`: trigger `DetailCubit.fetchDetail(movieId)`
- [x] Layout with `CustomScrollView`:
  - `SliverAppBar` with backdrop image (`CachedNetworkImage`), `expandedHeight: 300`, `pinned: true`
  - Body: Title, release year, rating, runtime, genre chips, synopsis text
- [x] **Watchlist Button:**
  - `FloatingActionButton` or `IconButton` with heart/bookmark icon
  - Use `BlocBuilder<WatchlistCubit, WatchlistState>` to toggle filled/outline icon
  - On tap: add or remove from watchlist via `WatchlistCubit`
- [x] Use `BlocBuilder<DetailCubit, DetailState>`:
  - `DetailLoading` → `LoadingIndicator`
  - `DetailLoaded` → full layout
  - `DetailError` → `ErrorView`

**5.9 Watchlist Screen**

- [x] Create `lib/features/watchlist/presentation/watchlist_screen.dart`
- [x] AppBar with "My Watchlist" title and back button
- [x] In `initState`: trigger `WatchlistCubit.loadWatchlist()`
- [x] Use `BlocBuilder<WatchlistCubit, WatchlistState>`:
  - `WatchlistInitial` → `LoadingIndicator`
  - `WatchlistLoaded` with empty list → "Your watchlist is empty"
  - `WatchlistLoaded` with items → `ListView.builder` of movie cards
  - `WatchlistError` → `ErrorView`
- [x] Each card wrapped in `Dismissible`:
  - Swipe to remove from watchlist
  - Show `SnackBar` confirming removal
- [x] Each card → navigate to Detail screen on tap

**5.10 End-to-End Navigation Wiring**

- [x] Splash → Login (if not authenticated) or Home (if authenticated)
- [x] Login → Home (on successful sign-in)
- [x] Home → Search (search icon tap)
- [x] Home → Watchlist (watchlist icon tap)
- [x] Home → Detail (movie card tap)
- [x] Search → Detail (result card tap)
- [x] Watchlist → Detail (movie card tap)
- [x] Detail → back to previous screen
- [x] Home Logout → Login (clear navigation stack)

### Phase 5 Validation Gate ✓

- [x] Splash auto-navigates to Login or Home based on auth
- [x] Google Sign-In works → redirects to Home
- [x] Home shows trending (horizontal) and popular (grid) from TMDB
- [x] Staff Pick card appears from backend (or gracefully hidden if backend sleeping)
- [x] Search returns results with debounce
- [x] Detail screen shows full movie info with backdrop image
- [x] Watchlist add/remove works via Firestore
- [x] Watchlist persists across app restarts (it's in Firestore)
- [x] SharedPreferences correctly remembers login status
- [x] All navigation flows work correctly
- [x] **All 6 features are functional**

---

## Phase 6: Submission Preparation

**Goal:** Test everything, document the code, and prepare for the defense.

**Prerequisites:** Phase 5 (all screens and features working)

### Task Checklist

**6.1 Comprehensive Testing**

Test every feature manually:

| # | Test Case | Expected Result |
|---|---|---|
| TC-01 | Splash → first launch | Goes to Login screen |
| TC-02 | Splash → already logged in | Goes to Home screen |
| TC-03 | Google Sign-In | Authenticates → Home screen |
| TC-04 | Sign Out | Returns to Login, clears session |
| TC-05 | Home: Trending loads | Horizontal list with movie posters |
| TC-06 | Home: Popular loads | 2-column grid with movie posters |
| TC-07 | Home: Staff Pick | Shows backend recommendation (or hidden gracefully) |
| TC-08 | Search: Type query | Results appear after ~500ms |
| TC-09 | Search: Empty query | Shows default text |
| TC-10 | Search: No results | Shows "No movies found" |
| TC-11 | Detail: Tap card | Full details with backdrop, genres, runtime |
| TC-12 | Detail: Add to watchlist | Icon toggles, movie saved in Firestore |
| TC-13 | Watchlist: View list | Shows all saved movies |
| TC-14 | Watchlist: Swipe remove | Removes movie, shows SnackBar |
| TC-15 | Watchlist: Persistence | Close app → reopen → watchlist intact (Firestore) |
| TC-16 | SharedPreferences | Close app → reopen → skips login (if was logged in) |
| TC-17 | No internet | Error view with Retry button |
| TC-18 | Back navigation | All screens navigate back correctly |

**6.2 Code Documentation**

- [ ] Add `///` doc comments to every public class
- [ ] Add `///` doc comments to every public method
- [ ] Add a file-level comment at the top of each file
- [ ] Remove all unused imports

**6.3 README.md**

- [ ] Create `README.md` in the project root with:
  - **Overview**: CineScope — a movie discovery app
  - **Architecture**: MVVM + Feature-Based diagram
  - **Setup Instructions**: Clone → API key → Firebase → `flutter pub get` → `flutter run`
  - **Technologies**: Flutter, Cubit, Dio, Firebase Auth, Firestore, SharedPreferences, TMDB API
  - **Backend**: Express on Render
  - **Attribution**: TMDB credit

**6.4 Code Hygiene**

- [x] Run `flutter analyze` → resolve all warnings
- [x] Verify `pubspec.yaml` has clean `name`, `description`, `version`
- [x] Confirm folder structure matches `plan.md`

**6.5 Defense Preparation**

- [ ] **Student A** reviews: `auth/` feature, `watchlist/` feature, backend code, `main.dart`, `app.dart`
- [ ] **Student B** reviews: `HomeCubit`, `ApiService`, `MoviesRepo`, models
- [ ] **Student C** reviews: `SearchCubit`, `DetailCubit`, all views, reusable widgets

Each student practices answering:

1. "Explain your architecture." → "MVVM + Feature-Based. Same folders as the sample: repos in data, Cubits in presentation/manager, Views in presentation/views."
2. "What is the Cubit?" → "It's our ViewModel. It manages state. We call a method, it emits a state, the UI rebuilds."
3. "Show me how API calls work." → Open `api_service.dart`, show Dio setup and one endpoint method.
4. "Show me Firestore." → Open `watchlist_repo.dart`, show collection path and CRUD.
5. "What does SharedPreferences do?" → "Stores login status locally so the user doesn't have to sign in every time."
6. "Explain the backend." → "Simple Express server returning JSON. Hosted free on Render. Flutter calls it with Dio."

**6.6 Live Coding Preparation (8 Marks)**

Practice these common modification requests:

| Possible Request | What to Do |
|---|---|
| "Add a new field to the movie card" | Add field to `Movie` model, update `fromJson()`, update `MovieCard` widget |
| "Change the primary color" | Go to `app_theme.dart`, change the hex value |
| "Add a new API endpoint" | Add method to `ApiService`, add method to the repo, call from Cubit |
| "Sort watchlist by date" | Modify Firestore query with `.orderBy('addedAt')` |
| "Change the grid to a list" | Replace `GridView.builder` with `ListView.builder` in the view |

**6.7 Submission Checklist**

- [ ] All 18 test cases pass
- [ ] `flutter analyze` reports zero issues
- [ ] All code has doc comments
- [ ] `README.md` is complete
- [ ] Backend is live on Render
- [ ] ZIP the `lib/` folder (or full project as required)
- [ ] Record a video demo showing all 6 features + backend
- [ ] All 3 team members can explain their assigned features
- [ ] **APP IS COMPLETE AND READY FOR SUBMISSION** ✅

### Phase 6 Validation Gate ✓

- [ ] All 18 test cases pass
- [ ] `flutter analyze` = zero issues
- [ ] Every public class and method has `///` doc comments
- [ ] `README.md` exists and renders correctly
- [ ] Backend is live and accessible
- [ ] All 3 students are prepared for individual defense
- [ ] Project is ready for submission

---

## Phase 7: Creative UI Enhancement

**Goal:** Add simple creative polish — bottom navigation, browse/watched/settings screens, and watchlist overflow menus — without breaking the 6 core professor features.

**Prerequisites:** Phase 5 complete (all screens functional)

### Task Checklist

**7.1 Roadmap**

- [x] Add Phase 7 section to `docs/roadmap.md` + update Appendix A file list

**7.2 Main Shell (Layout)**

- [x] Create `lib/app/main_shell.dart` — `BottomNavigationBar` + `IndexedStack` with 5 tabs: Home, Browse, Watchlist, Watched, Settings
- [x] Refactor auth navigation: Splash/Login → `MainShell` (not `HomeScreen` directly)
- [x] Slim `HomeScreen` AppBar — Search only; remove Watchlist + Logout icons

**7.3 Watchlist Overflow Menu**

- [x] Add `PopupMenuButton` (⋮) on each watchlist row
- [x] Menu items: View Details, Remove from Watchlist, Mark as Watched (stub → SnackBar in 7A)
- [x] Keep swipe-to-remove `Dismissible` gesture

**7.4 Browse Screen (Layout)**

- [x] Create `lib/features/movies/presentation/browse_screen.dart`
- [x] Genre `FilterChip` row (All, Action, Comedy, Drama, Sci-Fi, Horror)
- [x] Sort `DropdownButton` (Popular / Top Rated)
- [x] 2-column `GridView` of `MovieCard` using popular movies from `HomeCubit`

**7.5 Watched Screen (Layout)**

- [x] Create `lib/features/watched/presentation/watched_screen.dart`
- [x] Empty state: icon + "No watched movies yet" + subtitle
- [x] List row layout template (poster + title + year) ready for 7B data

**7.6 Settings Screen (Layout)**

- [x] Create `lib/features/settings/presentation/settings_screen.dart`
- [x] `SwitchListTile` dark mode (UI only in 7A; wired in 7B)
- [x] Sign out `ListTile` → `AuthCubit.signOut()` + navigate to Login
- [x] TMDB attribution footer text

### Phase 7A Validation Gate ✓

- [x] 5-tab bottom navigation works after login
- [x] All tab screens render without nested Scaffold conflicts
- [x] Watchlist overflow menu shows 3 options
- [x] Browse shows filter chips + movie grid
- [x] Settings logout works
- [x] `flutter analyze` = zero issues

---

### Phase 7B — Logic Wiring (Next)

**Goal:** Wire layout placeholders to real data and preferences.

- [ ] **7.8** Add `cineScopeLightTheme` in `theme.dart`; `SettingsCubit` + `PrefsService.isDarkMode` drives `MaterialApp.theme`
- [x] **7.9** `BrowseCubit` — client-side filter/sort on popular movies (no new TMDB endpoint)
- [ ] **7.10** `watched/` feature — `WatchedService` (SharedPreferences JSON), `WatchedCubit`, wire "Mark as Watched"
- [ ] **7.11** Manual smoke test + `flutter analyze`; append `docs/project_log.md`

### Phase 7B Validation Gate

- [ ] Theme toggle persists across app restarts
- [x] Browse filters actually filter the grid
- [ ] Watched list saves/removes via SharedPreferences
- [ ] "Mark as Watched" from watchlist menu works
- [ ] All 6 original professor features still work

---

## Appendix A: Complete File List

| Location | Files | Purpose |
|---|---|---|
| `lib/` | `main.dart` | App entry point |
| `lib/app/` | `app.dart`, `main_shell.dart` | MaterialApp + bottom nav shell |
| `lib/cubits/theme_cubit/` | `theme_cubit.dart`, `theme_state.dart` | Dark/light theme |
| `lib/core/theme/` | `app_theme.dart` | ThemeData |
| `lib/core/services/` | `api_service.dart`, `api_constants.dart`, `prefs_service.dart` | Shared services |
| `lib/core/widgets/` | `movie_card.dart`, `loading_indicator.dart`, `error_view.dart` | Shared widgets |
| `lib/features/auth/data/repos/` | `auth_repo.dart` | Firebase Auth wrapper |
| `lib/features/auth/presentation/manager/` | `auth_cubit.dart`, `auth_state.dart` | Auth ViewModel |
| `lib/features/auth/presentation/views/` | `login_view.dart`, `splash_view.dart` | Auth views |
| `lib/features/watchlist/data/repos/` | `watchlist_repo.dart` | Firestore CRUD |
| `lib/features/watchlist/presentation/manager/` | `watchlist_cubit.dart`, `watchlist_state.dart` | Watchlist ViewModel |
| `lib/features/watchlist/presentation/views/` | `watchlist_view.dart` | Watchlist view |
| `lib/features/watched/data/repos/` | `watched_repo.dart` | SharedPreferences watched list |
| `lib/features/watched/presentation/manager/` | `watched_cubit.dart`, `watched_state.dart` | Watched ViewModel |
| `lib/features/watched/presentation/views/` | `watched_view.dart` | Watched view |
| `lib/features/movies/data/models/` | `movie.dart`, `movie_detail.dart` | Data models |
| `lib/features/movies/data/repos/` | `movies_repo.dart` | TMDB API delegation |
| `lib/features/movies/presentation/manager/` | `home/`, `search/`, `detail/`, `browse/` | Movie Cubits |
| `lib/features/movies/presentation/views/` | `home_view.dart`, `search_view.dart`, `detail_view.dart`, `browse_view.dart` | Movie views |
| `lib/features/settings/presentation/views/` | `settings_view.dart` | Settings + logout |
| `lib/features/recommendation/data/repos/` | `recommendation_repo.dart` | Bonus backend call |
| `lib/features/recommendation/presentation/manager/` | `recommendation_cubit.dart`, `recommendation_state.dart` | Staff Pick ViewModel |
| **Total** | **~45 files** | Manageable for a beginner team |

## Appendix B: Package Summary

```yaml
dependencies:
  flutter_bloc: ^9.1.1          # Cubit state management (professor requirement)
  dio: ^5.11.0                  # HTTP client (professor requirement)
  firebase_core: ^4.12.1        # Firebase init
  firebase_auth: ^6.5.6         # Feature 1: Authentication
  cloud_firestore: ^6.7.1       # Feature 2: Watchlist
  google_sign_in: ^7.2.0        # Google OAuth
  shared_preferences: ^2.5.5    # Local storage (professor requirement)
  cached_network_image: ^3.4.1  # Image loading
  equatable: ^2.1.0             # State equality
```

> **Verified (2026-07-29):** `flutter pub get` resolves with zero errors. Locked versions: `dio` 5.11.0, `cloud_firestore` 6.7.1, `shared_preferences` 2.5.5 (minor bumps from earlier draft; all compatible).

---

> **End of Roadmap.** Execute each phase sequentially. Do not advance past a Validation Gate until every condition is met. This roadmap guarantees 20/20 + 3 bonus marks with the simplest, cleanest implementation possible.
