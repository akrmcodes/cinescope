# CineScope — Complete Project Plan

> **Course:** Mobile Programming Advanced  
> **Team Size:** 3 Students  
> **Total Marks:** 20/20 + 3 Bonus  
> **Date:** July 29, 2026  
> **Status:** Final  
> **App:** CineScope — A Minimalist Movie Discovery App

---

## Table of Contents

1. [Grading Alignment — How This Plan Guarantees 20/20 + 3 Bonus](#1-grading-alignment)
2. [Architecture Overview — MVVM + Feature-Based](#2-architecture-overview)
3. [Technology Stack & Dependencies](#3-technology-stack--dependencies)
4. [Folder Structure](#4-folder-structure)
5. [The 6 Core Features & API Mapping](#5-the-6-core-features--api-mapping)
6. [Data Models](#6-data-models)
7. [State Management — Cubits](#7-state-management--cubits)
8. [Screens & UI](#8-screens--ui)
9. [The Bonus Backend Strategy (+3 Marks)](#9-the-bonus-backend-strategy)
10. [Defense Preparation](#10-defense-preparation)

---

## 1. Grading Alignment

This section maps **every professor requirement** to a concrete implementation in the project to guarantee full marks.

| Professor Requirement | Our Implementation | Status |
|---|---|---|
| MVVM + Feature-Based Architecture | `lib/features/<name>/` each with `data/`, `logic/`, `presentation/` | ✅ |
| Feature 1: Firebase Authentication | Google Sign-In via `firebase_auth` + `google_sign_in` | ✅ |
| Feature 2: Firebase Firestore | Watchlist collection in Firestore — add/remove/read movies | ✅ |
| Feature 3: API Endpoint #1 | TMDB `/trending/movie/week` — Trending movies | ✅ |
| Feature 4: API Endpoint #2 | TMDB `/movie/popular` — Popular movies | ✅ |
| Feature 5: API Endpoint #3 | TMDB `/search/movie` — Search movies | ✅ |
| Feature 6: API Endpoint #4 | TMDB `/movie/{id}` — Movie details | ✅ |
| State Management: Cubit | Every feature uses a dedicated Cubit with `flutter_bloc` | ✅ |
| API via `dio` package | `ApiService` class wraps Dio for all TMDB HTTP calls | ✅ |
| At least 4 distinct Endpoints | 4 TMDB endpoints (trending, popular, search, details) | ✅ |
| Firebase Authentication | Google Sign-In flow | ✅ |
| Firebase Firestore | Watchlist stored per-user in Firestore | ✅ |
| Local Storage: `SharedPreferences` | Login status persistence + theme preference | ✅ |
| Minimalist UI | Dark theme, clean layout, standard Flutter widgets | ✅ |
| **BONUS (+3):** Backend | Tiny Node.js/Express server on Render returning JSON | ✅ |

### Marks Breakdown

| Criteria | Marks | How We Score |
|---|---|---|
| Defense & Live Coding | 8 | Each student understands their features + can modify code live |
| App Structure (MVVM + Features) | 4 | Clean folder structure, clear separation of concerns |
| Functionality (6 Features) | 4 | All 6 features fully working |
| Code Quality & UI | 4 | Clean code, minimalist UI, proper widgets |
| **Bonus: Backend** | **+3** | Simple Express server on Render |
| **Total** | **20 + 3** | |

> **⚠️ Critical Rule from Professor:** Missing a single feature (e.g., Firebase Auth) deducts marks across ALL criteria — not just the feature itself. This plan ensures **zero missing features**.

---

## 2. Architecture Overview

### MVVM + Feature-Based Architecture

The professor requires **MVVM combined with Feature-Based Architecture**. Here is how we implement it:

```
┌─────────────────────────────────────────────────────┐
│                    FEATURE-BASED                     │
│                                                     │
│  Each feature is a self-contained folder:           │
│                                                     │
│  ┌─────────────┐  ┌─────────────┐  ┌────────────┐  │
│  │    auth/     │  │  watchlist/  │  │  movies/   │  │
│  │  (Feature 1) │  │  (Feature 2) │  │(Features   │  │
│  │             │  │             │  │  3,4,5,6)  │  │
│  └─────────────┘  └─────────────┘  └────────────┘  │
│                                                     │
│  Inside each feature folder → MVVM layers:          │
│                                                     │
│  ┌──────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │  Model    │  │  ViewModel   │  │    View      │  │
│  │  (data/)  │  │  (logic/)    │  │(presentation)│  │
│  │          │  │  = Cubit      │  │  = Screen    │  │
│  └──────────┘  └──────────────┘  └──────────────┘  │
└─────────────────────────────────────────────────────┘
```

### How MVVM Maps to Our Code

| MVVM Layer | Our Implementation | Folder |
|---|---|---|
| **Model** | Data classes, API service, Firestore service | `data/` inside each feature |
| **ViewModel** | Cubit (manages state, calls Model layer) | `logic/` inside each feature |
| **View** | Screen widgets (reacts to Cubit state) | `presentation/` inside each feature |

### Dependency Flow (One Direction Only)

```
View (Screen) ──uses──▶ ViewModel (Cubit) ──uses──▶ Model (Data)
```

- **View** knows about ViewModel (reads state, calls methods).
- **ViewModel** knows about Model (fetches data, transforms it).
- **Model** knows about nothing above it (pure data).

> **For Defense:** "We use MVVM where the View is our Screen, the ViewModel is our Cubit, and the Model is our data layer. Combined with Feature-Based Architecture, each feature is an independent folder with its own MVVM layers."

---

## 3. Technology Stack & Dependencies

### Flutter SDK

| Requirement | Value |
|---|---|
| Flutter Channel | Stable |
| Minimum Dart SDK | `>=3.0.0` |

### Packages (`pubspec.yaml`)

| Package | Version | Purpose | Why We Need It |
|---|---|---|---|
| `flutter_bloc` | ^9.1.1 | Cubit state management | Professor requires Cubit |
| `dio` | ^5.11.0 | HTTP networking | Professor requires `dio` for API calls |
| `firebase_core` | ^4.12.1 | Firebase initialization | Required for Firebase services |
| `firebase_auth` | ^6.5.6 | Firebase Authentication | Feature 1 |
| `cloud_firestore` | ^6.7.1 | Firebase Firestore | Feature 2 (Watchlist) |
| `google_sign_in` | ^7.2.0 | Google OAuth flow | Login method |
| `shared_preferences` | ^2.5.5 | Local key-value storage | Professor requires SharedPreferences |
| `cached_network_image` | ^3.4.1 | Image caching & placeholders | Smooth image loading |
| `equatable` | ^2.1.0 | Value equality for states | Clean Cubit states |

> **Note:** We use only **9 packages**. Every single one is justified by a professor requirement. No unnecessary complexity. Versions verified with `flutter pub get` on 2026-07-29 (zero resolution errors).

---

## 4. Folder Structure

```
lib/
│
├── main.dart                                    # App entry point
│
├── app/                                         # App-level configuration
│   ├── app.dart                                # MaterialApp setup + MultiBlocProvider
│   └── theme.dart                              # ThemeData (dark theme, colors)
│
├── core/                                        # Shared utilities
│   ├── services/
│   │   ├── api_service.dart                    # Dio HTTP client (all TMDB calls)
│   │   └── api_constants.dart                  # Base URL, API key, image URLs
│   └── widgets/
│       ├── movie_card.dart                     # Reusable movie card widget
│       ├── loading_indicator.dart              # Centered loading spinner
│       └── error_view.dart                     # Error message + retry button
│
├── features/                                    # Feature-Based Architecture
│   │
│   ├── auth/                                   # Feature 1: Firebase Authentication
│   │   ├── data/
│   │   │   └── auth_service.dart              # FirebaseAuth + GoogleSignIn wrapper
│   │   ├── logic/
│   │   │   ├── auth_cubit.dart                # ViewModel: manages auth state
│   │   │   └── auth_state.dart                # States: Initial, Loading, Authenticated, etc.
│   │   └── presentation/
│   │       ├── login_screen.dart              # View: Login UI
│   │       └── splash_screen.dart             # View: Splash + auth check
│   │
│   ├── watchlist/                              # Feature 2: Firebase Firestore
│   │   ├── data/
│   │   │   └── watchlist_service.dart          # Firestore CRUD operations
│   │   ├── logic/
│   │   │   ├── watchlist_cubit.dart            # ViewModel: manages watchlist state
│   │   │   └── watchlist_state.dart            # States: Initial, Loaded, Error
│   │   └── presentation/
│   │       └── watchlist_screen.dart           # View: Saved movies list
│   │
│   └── movies/                                 # Features 3,4,5,6: API Integration
│       ├── data/
│       │   ├── models/
│       │   │   ├── movie.dart                 # Movie list model (from API)
│       │   │   └── movie_detail.dart          # Movie detail model (from API)
│       │   └── movie_repository.dart          # Calls ApiService, returns models
│       ├── logic/
│       │   ├── home/
│       │   │   ├── home_cubit.dart            # ViewModel: trending + popular
│       │   │   └── home_state.dart            # States for home data
│       │   ├── search/
│       │   │   ├── search_cubit.dart          # ViewModel: search results
│       │   │   └── search_state.dart          # States for search
│       │   └── detail/
│       │       ├── detail_cubit.dart          # ViewModel: single movie detail
│       │       └── detail_state.dart          # States for detail
│       └── presentation/
│           ├── home_screen.dart               # View: Trending + Popular
│           ├── search_screen.dart             # View: Search bar + results
│           └── detail_screen.dart             # View: Full movie info
│
└── backend/                                     # BONUS: Backend feature
    ├── data/
    │   └── backend_service.dart                # Dio call to our custom backend
    └── logic/
        ├── recommendation_cubit.dart           # ViewModel: fetches recommendation
        └── recommendation_state.dart           # States for recommendation
```

### Why This Structure? (Defense Answer)

| Question | Answer |
|---|---|
| Why Feature-Based? | "Each feature is independent. If we remove `watchlist/`, the rest of the app still works." |
| Why MVVM inside features? | "Separation of concerns. Data handles API/Firestore. Cubit handles logic. Screen handles UI." |
| Where is the ViewModel? | "The Cubit IS the ViewModel. It receives events, processes data, and emits states that the View reacts to." |
| What is `core/`? | "Shared code used by multiple features — the API client, constants, and reusable widgets." |

---

## 5. The 6 Core Features & API Mapping

### Feature Map

| # | Feature Name | Type | Technology | Cubit |
|---|---|---|---|---|
| **F1** | User Authentication | Firebase Auth | `firebase_auth` + `google_sign_in` | `AuthCubit` |
| **F2** | Watchlist (Save Movies) | Firebase Firestore | `cloud_firestore` | `WatchlistCubit` |
| **F3** | Browse Trending Movies | API Endpoint #1 | Dio → TMDB `/trending/movie/week` | `HomeCubit` |
| **F4** | Browse Popular Movies | API Endpoint #2 | Dio → TMDB `/movie/popular` | `HomeCubit` |
| **F5** | Search Movies | API Endpoint #3 | Dio → TMDB `/search/movie` | `SearchCubit` |
| **F6** | View Movie Details | API Endpoint #4 | Dio → TMDB `/movie/{id}` | `DetailCubit` |

### API Details — TMDB (The Movie Database)

| Detail | Value |
|---|---|
| Base URL | `https://api.themoviedb.org/3` |
| Auth | API Key via query param `?api_key=YOUR_KEY` |
| Image Base | `https://image.tmdb.org/t/p/` |
| Poster Size | `w500` |
| Backdrop Size | `w780` |
| Cost | **Free** (non-commercial / educational) |

#### The 4 Required API Endpoints

| # | Feature | Method | Endpoint | Key Parameters | Response Key |
|---|---|---|---|---|---|
| 1 | Trending | `GET` | `/trending/movie/week` | `api_key` | `results` |
| 2 | Popular | `GET` | `/movie/popular` | `api_key`, `page` | `results` |
| 3 | Search | `GET` | `/search/movie` | `api_key`, `query` | `results` |
| 4 | Details | `GET` | `/movie/{movie_id}` | `api_key` | Direct object |

### Firebase Services

#### Firebase Authentication (Feature 1)

| Aspect | Detail |
|---|---|
| Sign-In Method | Google Sign-In |
| What It Does | User taps "Sign in with Google" → Firebase creates/retrieves user account |
| Persistence | Firebase handles session persistence automatically |
| We Also Store | Login status in `SharedPreferences` (`isLoggedIn = true/false`) |

#### Firebase Firestore (Feature 2 — Watchlist)

| Aspect | Detail |
|---|---|
| Collection | `users/{userId}/watchlist` |
| Document Fields | `movieId` (int), `title` (String), `posterPath` (String), `rating` (double), `addedAt` (Timestamp) |
| Operations | Add movie, Remove movie, Get all watchlist movies |
| Security | Each user can only read/write their own watchlist (Firestore rules) |

### Local Storage — SharedPreferences

| Key | Type | Purpose |
|---|---|---|
| `isLoggedIn` | `bool` | Remember if user was logged in (skip login on restart) |
| `isDarkMode` | `bool` | Store user's theme preference (optional simple toggle) |

> **For Defense:** "We use SharedPreferences for lightweight local data like login status, and Firestore for structured data like the watchlist that needs to sync across devices."

---

## 6. Data Models

### 6.1 `Movie` (List/Grid Display)

Used for trending, popular, and search results.

| Field | Type | TMDB JSON Source |
|---|---|---|
| `id` | `int` | `id` |
| `title` | `String` | `title` |
| `posterPath` | `String` | `poster_path` |
| `rating` | `double` | `vote_average` |
| `releaseDate` | `String` | `release_date` |
| `overview` | `String` | `overview` |

- **Factory:** `Movie.fromJson(Map<String, dynamic> json)`
- **Method:** `Map<String, dynamic> toJson()` (for Firestore storage)
- **Image URL:** Constructed in the widget: `${ApiConstants.imageBase}${ApiConstants.posterSize}${movie.posterPath}`

### 6.2 `MovieDetail` (Detail Screen)

Extended model fetched when user taps a movie.

| Field | Type | TMDB JSON Source |
|---|---|---|
| `id` | `int` | `id` |
| `title` | `String` | `title` |
| `overview` | `String` | `overview` |
| `posterPath` | `String` | `poster_path` |
| `backdropPath` | `String` | `backdrop_path` |
| `rating` | `double` | `vote_average` |
| `releaseDate` | `String` | `release_date` |
| `runtime` | `int` | `runtime` |
| `genres` | `List<String>` | `genres[].name` |

- **Factory:** `MovieDetail.fromJson(Map<String, dynamic> json)`

---

## 7. State Management — Cubits

Every Cubit follows the same simple pattern:

```
┌──────────┐    Method Call    ┌───────────┐    Success    ┌──────────┐
│ Initial  │ ───────────────▶ │  Loading  │ ────────────▶ │  Loaded  │
└──────────┘                   └───────────┘               └──────────┘
                                    │
                                    │ Failure
                                    ▼
                               ┌───────────┐
                               │   Error   │
                               └───────────┘
```

### Cubits Overview

| Cubit | Feature | States | Methods |
|---|---|---|---|
| `AuthCubit` | F1 | `AuthInitial`, `AuthLoading`, `Authenticated`, `Unauthenticated`, `AuthError` | `signInWithGoogle()`, `signOut()`, `checkAuth()` |
| `WatchlistCubit` | F2 | `WatchlistInitial`, `WatchlistLoaded(List<Movie>)`, `WatchlistError` | `loadWatchlist()`, `addMovie(Movie)`, `removeMovie(int id)` |
| `HomeCubit` | F3, F4 | `HomeInitial`, `HomeLoading`, `HomeLoaded(trending, popular)`, `HomeError` | `fetchHomeData()` |
| `SearchCubit` | F5 | `SearchInitial`, `SearchLoading`, `SearchLoaded(List<Movie>)`, `SearchEmpty`, `SearchError` | `search(String query)` |
| `DetailCubit` | F6 | `DetailInitial`, `DetailLoading`, `DetailLoaded(MovieDetail)`, `DetailError` | `fetchDetail(int id)` |

> **For Defense:** "Each Cubit follows the same pattern: Initial → Loading → Loaded or Error. The View uses `BlocBuilder` to react to these states and show the appropriate UI."

---

## 8. Screens & UI

### Screen Map

| Screen | Route Purpose | Key Widgets |
|---|---|---|
| **Splash** | App entry → check auth status | `Center`, `CircularProgressIndicator` |
| **Login** | Google Sign-In button | `ElevatedButton.icon`, `BlocListener` |
| **Home** | Trending (horizontal) + Popular (grid) | `ListView.builder`, `GridView.builder` |
| **Search** | Search bar + results grid | `TextField`, `GridView.builder` |
| **Detail** | Full movie info + add to watchlist | `SliverAppBar`, `CachedNetworkImage` |
| **Watchlist** | Saved movies from Firestore | `ListView.builder`, `Dismissible` |

### Navigation Flow

```
Splash ──▶ Login ──▶ Home ──▶ Search
                       │         │
                       ▼         ▼
                    Detail ◀─────┘
                       │
                       ▼
                   Watchlist
```

### Visual Identity

| Element | Value |
|---|---|
| Primary Color | Amber Gold `#F5A623` |
| Background | Deep Charcoal `#121212` |
| Surface | Dark Gray `#1E1E1E` |
| Text Primary | Off-White `#F5F5F5` |
| Text Secondary | Muted Gray `#9E9E9E` |
| Brightness | `Brightness.dark` |

> **Design Philosophy:** Dark theme, movie posters as hero elements, minimal chrome, standard Flutter widgets the professor taught in class.

---

## 9. The Bonus Backend Strategy

### Goal: Guarantee +3 Bonus Marks with Minimum Effort

The professor says: *"Any backend framework is allowed."* We build the **simplest possible backend** that returns JSON and deploy it **for free**.

### The Plan

| Aspect | Decision |
|---|---|
| **Framework** | Node.js + Express (3 files, ~30 lines total) |
| **What It Does** | Returns a simple JSON response (e.g., a "movie recommendation of the day") |
| **Hosting** | [Render.com](https://render.com) — free tier, zero credit card, auto-deploy from GitHub |
| **Endpoint** | `GET /api/recommendation` → returns `{ "title": "...", "reason": "...", "movieId": 123 }` |
| **In the App** | Home screen shows a "Staff Pick" card that fetches from our backend |

### Backend Structure (Ultra-Simple)

```
backend/
├── package.json          # Node.js project file
├── index.js              # Express server (~25 lines)
└── data.json             # Static recommendation data
```

### How `index.js` Works

```
1. Import Express
2. Read data.json
3. app.get('/api/recommendation', (req, res) => res.json(data))
4. Listen on PORT
```

That's it. ~25 lines of JavaScript. Deployed on Render for free.

### How It Integrates with the Flutter App

1. `backend_service.dart` — A Dio `GET` call to `https://your-app.onrender.com/api/recommendation`.
2. `RecommendationCubit` — Fetches on Home screen init, emits the recommendation data.
3. Home screen — Shows a small "Staff Pick" card at the top with the recommendation.

### Deployment Steps (5 Minutes)

1. Create the 3 backend files.
2. Push to a GitHub repository.
3. Go to [render.com](https://render.com) → New Web Service → Connect GitHub repo.
4. Set Start Command to `node index.js`.
5. Deploy. Copy the URL. Paste into `api_constants.dart`.

> **For Defense:** "We created a simple Express backend that returns a movie recommendation. It's hosted for free on Render. Our Flutter app calls it with Dio, just like the TMDB API."

---

## 10. Defense Preparation

### Team Task Division (3 Students)

| Student | Features Owned | Files They Must Know |
|---|---|---|
| **Student A** | F1 (Auth) + F2 (Watchlist) + Bonus Backend | `auth/`, `watchlist/`, `backend/`, `main.dart`, `app.dart` |
| **Student B** | F3 (Trending) + F4 (Popular) + Core Services | `movies/logic/home/`, `core/services/`, `movie_repository.dart` |
| **Student C** | F5 (Search) + F6 (Detail) + UI Widgets | `movies/logic/search/`, `movies/logic/detail/`, `core/widgets/`, all screens |

### Key Questions Every Student Must Answer

| Question | Answer |
|---|---|
| What architecture do you use? | "MVVM combined with Feature-Based Architecture." |
| What is the ViewModel? | "The Cubit. It manages state and acts as the bridge between data and UI." |
| Why Cubit and not Bloc? | "Cubit is simpler — we call methods directly instead of adding events. Same package (`flutter_bloc`)." |
| How do you call the API? | "Using the `dio` package. Our `ApiService` class wraps all HTTP calls." |
| How many endpoints? | "Four: trending, popular, search, and movie details — all from TMDB." |
| What is Firestore used for? | "Storing the user's watchlist. Each user has their own sub-collection." |
| What is SharedPreferences used for? | "Storing simple local data like login status so the user doesn't have to log in every time." |
| What does the backend do? | "It's a simple Express server that returns a movie recommendation as JSON. We host it for free on Render." |

---

> **End of Plan.** This document guarantees coverage of every professor requirement with the simplest, cleanest, most defensible implementation possible. Follow the `roadmap.md` for step-by-step execution.
