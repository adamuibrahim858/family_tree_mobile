# Salman Family Tree Mobile App

A mobile family-tree application built with Flutter, providing family directory browsing, tree hierarchy, media galleries, events, and family documentaries with offline-first support via Drift SQLite.

## Features

- **Offline-First Synchronization**: Local caching via Drift SQLite with automatic synchronization to the backend API.
- **Family Directory & Tree**: View and search family members, relationships, and profiles.
- **Documentaries**: Family history video documentaries with YouTube and media streaming support.
- **Events & Galleries**: Community events and photo galleries with offline caching.
- **Dynamic Profile**: Configurable local profile and member linking.

---

## Prerequisites

- **Flutter SDK**: `>=3.12.2` (Recommended: latest stable channel)
- **Dart SDK**: `^3.12.2`

---

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/<your-repo>/family_tree_mobile.git
cd family_tree_mobile
```

### 2. Configure Environment

Copy `.env.example` to create `.env`:

```bash
# Windows PowerShell
Copy-Item .env.example .env

# macOS / Linux
cp .env.example .env
```

Edit `.env` to configure your API endpoint:
```env
API_BASE_URL=http://127.0.0.1:8000/api
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run Static Code Analysis

Ensure all static analysis checks pass:

```bash
flutter analyze
```

### 5. Run Tests

Execute the unit and widget test suite:

```bash
flutter test
```

### 6. Run Application

```bash
flutter run
```

---

## Project Structure

```
lib/
├── core/
│   ├── database/       # Drift SQLite database, tables, and migrations
│   └── network/        # Dio API client configuration & interceptors
├── features/
│   ├── documentaries/  # Models, repositories, and API services
│   ├── events/         # Events data layer & sync logic
│   ├── galleries/      # Gallery data layer & photo viewer
│   └── persons/        # Person models, relation types, and repositories
├── screens/            # Application screens (Home, Profile, Tree, etc.)
└── widgets/            # Reusable components and feature-specific widgets
```
