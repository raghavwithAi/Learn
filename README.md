# Learn — AI Engineer / Founder Learning App

A Flutter app that teaches Computer Basics → AI Agents → Startup Founder,
with XP, streaks, achievements, certificates, offline progress, and an
AI Mentor chat.

## Run it

```bash
flutter pub get
flutter run
```

(Requires the Flutter SDK installed — see the "Terminal" and "Computer
Basics" topics inside the app once it's running, for the irony-free
version: you'll need Flutter installed on your computer first. Install
guide: https://docs.flutter.dev/get-started/install)

## Project structure (clean architecture)

```
lib/
  core/
    models/        ← data shapes (Topic, Lesson, UserProgress...)
    services/       ← Hive storage, AI Mentor API client
    theme/          ← colors, fonts, design tokens
  data/
    curriculum.dart ← ALL course content lives here
  providers/
    progress_provider.dart ← XP/streak/completion state (single source of truth)
  presentation/
    screens/        ← one file per app screen
    widgets/         ← reusable UI pieces (XP bar, topic card, etc.)
  main.dart          ← app entry point + bottom navigation
```

## What's fully built vs. a template

- **Fully built topics** (real lessons + quiz + project): Git, Python,
  Prompt Engineering — use these as your copy-paste template.
- **All other topics** (Docker, Flutter, RAG, LangGraph, Figma, etc.) are
  registered in `curriculum.dart` with real titles, descriptions,
  categories, levels, and prerequisites — but empty lesson lists. The UI
  shows "Content coming soon" for these instead of crashing.

To add real content to any topic: open `lib/data/curriculum.dart`, copy
the shape of `gitTopic`, and swap in your own lessons/quiz/project text.

## Connecting the AI Mentor for real

`lib/core/services/ai_mentor_service.dart` currently points at a
placeholder URL. To make it work:
1. Build a tiny backend (FastAPI or Node/Express — both are in the
   curriculum!) with one endpoint, e.g. `POST /api/mentor`.
2. That backend holds your real Anthropic API key (never put a real key
   inside the Flutter app itself — it can be extracted).
3. The backend calls `client.messages.create(...)` and returns the reply.
4. Update `baseUrl` in `ai_mentor_service.dart` to your backend's URL.

## Beginner glossary (terms used throughout this codebase)

- **Widget** — a piece of UI in Flutter (a button, a screen, a whole app).
- **State management** — how the app remembers changing data (XP, streak)
  and updates every screen that shows it. This app uses `Provider`.
- **ChangeNotifier** — a class that can tell listening widgets "I changed,
  rebuild yourself." `ProgressProvider` is one.
- **Hive** — the local (on-device) database used for offline mode.
- **Repository / Service pattern** — wrapping external systems (a
  database, an API) in one class so the rest of the app doesn't depend
  on *how* that system works.
- **Clean architecture** — separating "what the data looks like" (models),
  "how to fetch/save it" (services), and "how it's displayed" (screens)
  into different layers, so each can change independently.
