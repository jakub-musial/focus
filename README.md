# Focus App

Focus App is a mobile productivity application created as an engineering thesis project. It combines focus timer workflows with task management, tagging, authentication, local persistence, cloud sync, and productivity statistics in one coherent Flutter app.

The goal of the project was not only to measure time, but to support intentional work. Instead of treating focus sessions as isolated timer events, the app connects them with tasks and tags, making it possible to review what the user worked on, how long they stayed focused, and how their habits change over time.

## Project Overview

This application was designed for users who want to structure their work sessions, organize responsibilities, and review historical productivity data in a simple mobile interface.

The main idea behind the project is to connect three areas that are often separated in productivity tools:

- focused work sessions,
- task planning,
- and retrospective analysis.

As a result, Focus App works both as a daily focus companion and as a data-driven self-management tool.

## Core Features

- Focus sessions with two timer modes: `countdown` and `stopwatch`
- Session setup with configurable duration and selected activity tag
- Running session view with pause/resume support and break time tracking
- Automatic saving of completed focus sessions
- Task management with title, description, completion state, and manual ordering
- Tag management with custom names, colors, and ordering
- Productivity statistics visualized for day, week, month, and year
- User authentication with registration, login, and logout
- Local data storage for app responsiveness and persistence
- Firebase synchronization for authenticated users
- Seeded starter data for demo and development scenarios

## What The App Tracks

Each focus session can store:

- timer type,
- selected tag,
- optional related task,
- session start and end timestamps,
- effective focus duration,
- and accumulated break duration.

This makes the app useful not only during work, but also later when reviewing productivity patterns.

## Architecture And Technical Highlights

The project uses a modular, feature-based structure with separate `data`, `domain`, and `presentation` layers. Business logic is handled through repositories and use cases, while the UI is driven by `Cubit` state management.

Key technical aspects:

- `Flutter` and `Dart` for the cross-platform client
- `flutter_bloc` for predictable state management
- `GetIt` for dependency injection
- `Drift` for the local relational database layer
- `Firebase Authentication` for account management
- `Cloud Firestore` for remote data persistence
- `fl_chart` for statistics and data visualization
- `SharedPreferences` for lightweight local configuration flags

The repository follows a local-first approach:

- data is stored locally for fast access and reliable app behavior,
- and synchronized remotely when the user is authenticated.

## Why This Project Matters In My Portfolio

This repository represents more than a basic timer app. It demonstrates the ability to design and implement a complete mobile product with:

- a clear product idea,
- a non-trivial domain model,
- persistent local storage,
- cloud-backed user accounts,
- modular application architecture,
- and analytical views built on real user activity data.

It also reflects engineering decisions around separation of concerns, maintainability, and combining UX goals with practical data modeling.

## Repository Structure

```text
lib/
  core/             shared types, utilities, database setup
  config/           Firebase configuration
  features/
    auth/           authentication flow
    focus_session/  timer, session setup, running session logic
    task/           task management
    tag/            tag management
    stats/          productivity statistics
  shared/           shared UI/domain helpers
```

## Running The Project

```bash
flutter pub get
flutter run
```

The project is configured as a Flutter application and uses Firebase services. The repository already contains Firebase-related project files used during development of the thesis version.

## Status

This project was developed as an engineering thesis application and is now maintained as a portfolio project presenting both the product concept and the implementation approach.
