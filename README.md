# Expense Tracker — Fullstack

A cross-platform expense tracking app with a Flutter frontend and a Java Spring Boot REST API backend, backed by MySQL.

## Overview

Users can log expenses with a title, amount, category, and date, view spending broken down by category (bar chart + pie chart), and switch between light/dark themes. All data is persisted server-side via a REST API rather than stored only on-device.

## Architecture

```
frontend/   Flutter app (Dart) — UI, state management, calls the backend API
backend/    Spring Boot app (Java) — REST API, business logic, MySQL persistence
```

The frontend communicates with the backend over HTTP using JSON.

## Tech Stack

**Frontend:** Flutter, Dart, Riverpod, `http` package
**Backend:** Java, Spring Boot, Spring Data JPA, MySQL, Lombok, Bean Validation
**Architecture patterns:** layered backend (Controller → Service → Repository), DTOs decoupled from entities, centralized exception handling

## API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/expenses` | List all expenses |
| POST | `/api/expenses` | Create a new expense |
| DELETE | `/api/expenses/{id}` | Delete an expense by id |

## Getting Started

See the individual READMEs for setup instructions:
- [`frontend/README.md`](frontend/README.md) — running the Flutter app
- [`backend/README.md`](backend/README.md) — running the Spring Boot API and setting up MySQL

Both need to be running simultaneously for the app to work end-to-end.

## Notes

- The backend externalizes database credentials via environment variables (`DB_USERNAME`, `DB_PASSWORD`) — no secrets are committed to this repo.