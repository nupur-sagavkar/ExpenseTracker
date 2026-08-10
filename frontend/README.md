# Expense Tracker

A cross-platform expense tracking app built with Flutter. Users can log expenses with a category, amount, and date, view spending broken down by category in a chart, and switch between light and dark themes.

## Features

- **Add & delete expenses** — capture title, amount, category, and date, with an undo option after deletion via a snackbar
- **Category tagging** — Food, Travel, Leisure, and Work, each with its own icon
- **Spending chart** — visual breakdown of expenses by category (adapts to a side-by-side layout on wider screens)
- **Light/dark theme toggle** — persisted app-wide via state management
- **Responsive layout** — UI adjusts between mobile and tablet/desktop widths
- **Cross-platform** — runs on Android, iOS, web, Windows, macOS, and Linux from a single codebase

## Tech Stack

- **Framework:** Flutter (Dart)
- **State Management:** Riverpod (`flutter_riverpod`) for theme state
- **Packages:** `intl` (date formatting), `uuid` (unique expense IDs), `pie_chart` (category breakdown visualization), `http` (backend API calls)

## Architecture

- `lib/models/` — `Expense` and `ExpenseBucket` data models
- `lib/providers/` — Riverpod state notifiers (theme)
- `lib/services/` — API client for the backend
- `lib/utils/` — shared helpers (e.g. category color palette)
- `lib/widgets/` — reusable UI components (expense list, new-expense form, chart, navigation drawer)
- `lib/screens/` — top-level screens (chart view, settings)

## Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed
- The backend API running (see [`../backend/README.md`](../backend/README.md))

### Run locally
```bash
cd frontend
flutter pub get
flutter run
```

To run in the browser instead of a device/emulator:
```bash
flutter run -d chrome
```

## Notes

- This app talks to a Spring Boot backend for data persistence — see the root [README](../README.md) for the full system overview.