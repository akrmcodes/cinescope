# CineScope — Agent Instructions

Academic Flutter app: movie discovery with MVVM + Feature-Based architecture.
Full plan: `docs/plan.md` · Roadmap: `docs/roadmap.md` · Log: `docs/project_log.md`

## Priorities

1. **Simplicity** — beginner students must explain every file in defense
2. **Follow the plan** — no extra packages, folders, or architecture
3. **Log every completed task** in `docs/project_log.md` (newest first)

## Stack

Flutter · Cubit (`flutter_bloc`) · Dio · Firebase Auth + Firestore · SharedPreferences · TMDB · Express bonus in `server/`

## Structure

```
lib/features/<feature>/{data,presentation/manager,presentation/views}/
lib/core/{services,widgets,theme}/
lib/app/                    # MaterialApp + MainShell
lib/cubits/theme_cubit/     # app-wide theme
lib/features/recommendation/  # bonus recommendation client
```

## Hard Rules

- Cubit only (not Bloc events); tri-state: Initial → Loading → Loaded/Error
- UI: dark theme, Amber `#F5A623`, standard widgets, reuse core widgets
- Dependency flow: views → manager (Cubit) → data/repos only
- After each completed task → append to `docs/project_log.md`

Cursor-specific scoped rules live in `.cursor/rules/*.mdc`.
