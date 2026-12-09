# Salman Family — Architecture, Database Schema & API Integration Plan

This document outlines the architecture of `family_tree_mobile`, the relational database schema for your backend API, visual flowcharts for data synchronization and entity relationships, and a phased plan to build and connect the backend API.

---

## 1. System Architecture Flowchart

Currently, the mobile app operates in **offline prototype mode** using Drift SQLite seeded from `PrototypeData`. When you connect your backend API, the Repositories act as the single boundary between the local SQLite cache and your remote REST API.

```mermaid
flowchart TD
    UI["Flutter UI Layer (Screens & Widgets)"]
    Nav["HomeBottomNavigation (Home, Tree, Profile)"]
    Repo["Repository Layer (Person, Event, Gallery, Documentary)"]
    LocalDB["Local Drift SQLite (AppDatabase, schemaVersion 4)"]
    Seed["PrototypeData (Static Fallback Seed)"]
    ApiClient["HTTP Client (Dio + Bearer Auth + .env API_BASE_URL)"]
    Backend["Backend REST API (/api/*)"]
    ServerDB[("Server Database (PostgreSQL / MySQL)")]
    Media["Object Storage / CDN (Photos & Videos)"]

    UI --> Nav
    UI --> Repo
    Repo -->|"1. Read immediately (Offline-First)"| LocalDB
    LocalDB -.->|"First-run prototype seed"| Seed
    Repo -->|"2. Manual Sync / Create / Update / Delete"| ApiClient
    ApiClient -->|"HTTPS JSON + Bearer Token"| Backend
    Backend --> ServerDB
    Backend --> Media
```

---

## 2. Offline-First Sync & Write Flow

```mermaid
sequenceDiagram
    participant U as User / Screen
    participant R as Repository
    participant DB as Drift SQLite
    participant API as Backend API

    Note over U,DB: Initial Screen Load (Zero Network Wait)
    U->>R: getCachedItems()
    R->>DB: SELECT * FROM table
    DB-->>R: Cached rows
    R-->>U: Render UI immediately

    Note over U,API: Manual Refresh / Sync
    U->>R: syncItems()
    R->>API: GET /api/resource?page=1&per_page=100
    alt API Reachable (200 OK)
        API-->>R: JSON {"data": [...]}
        R->>DB: Upsert rows + remove stale IDs + update lastSyncedAt
        DB-->>R: Updated local list
        R-->>U: Show synced data
    else Network / Server Error
        API-->>R: Timeout / Error
        R-->>U: Preserve cached SQLite data + show non-blocking notice
    end

    Note over U,API: Create / Update / Delete (Protected)
    U->>R: create / update / delete (with Bearer Token)
    R->>API: POST / PUT / DELETE with Authorization header
    API-->>R: 200 / 201 / 204
    R->>DB: Persist or remove row locally
    R-->>U: Update UI
```

---

## 3. Entity-Relationship Diagram (ERD)

```mermaid
erDiagram
    USERS ||--o{ PERSONS : "created_by"
    USERS ||--o{ EVENTS : "created_by"
    USERS ||--o{ EVENT_RSVPS : "rsvps"
    EVENTS ||--o{ EVENT_RSVPS : "has"
    PERSONS ||--o{ PERSONS : "father_id"
    PERSONS ||--o{ PERSONS : "mother_id"
    PERSONS ||--o{ GALLERIES : "person_id"
    PERSONS ||--o{ DOCUMENTARIES : "person_id"

    USERS {
        bigint id PK
        string name
        string email UK
        string password
    }

    PERSONS {
        bigint id PK
        string title
        string first_name
        string middle_name
        string last_name
        string gender
        string date_of_birth
        string date_of_death
        string marital_status
        string phone
        string email
        string status
        bigint father_id FK
        bigint mother_id FK
        bigint created_by FK
    }

    EVENTS {
        bigint id PK
        string title
        string type
        datetime starts_at
        datetime ends_at
        string location
        string status
        bigint created_by FK
    }

    EVENT_RSVPS {
        bigint id PK
        bigint event_id FK
        bigint user_id FK
        string status
    }

    GALLERIES {
        bigint id PK
        bigint person_id FK
        string title
        string cover_photo
        json photos
    }

    DOCUMENTARIES {
        bigint id PK
        bigint person_id FK
        string title
        text content
        json photos
        string video_url
        string status
    }
```

---

## 4. Mobile Project Layer Breakdown

- **Entry & Routing (`lib/main.dart`)**:
  - Registers named routes: `/home`, `/profile`, `/persons`, `/histories`, `/documentaries`, `/events`, `/galleries`, `/chats`, `/tree`, `/notifications`.
- **Core (`lib/core/`)**:
  - `database/database.dart`: Drift `AppDatabase` (`schemaVersion = 4`) managing `Events`, `Galleries`, `Documentaries`, `Persons`, and client-only `LocalProfiles`.
  - `data/prototype_data.dart`: Hardcoded prototype dataset used for first-run seeding and static screens (`histories`, `chats`, `notifications`).
- **Features (`lib/features/`)**:
  - `persons/`, `events/`, `galleries/`, `documentaries/` each contain immutable `models/` (with `fromJson`, `toJson`, and snake_case `toRequestBody`) and `repositories/`.
- **Screens & Widgets (`lib/screens/`, `lib/widgets/`)**:
  - Fixed `HomeBottomNavigation` across all screens (`Home`, `Tree`, `Profile`).
  - Interactive `FamilyTreeCanvas` computing generations, couple links, and relationship labels (`You`, `Father`, `Mother`, `Spouse`, `Sister`, `Brother`, etc.) from `father_id` / `mother_id`.

---

## 5. Backend SQL Database Schema

> **Client-Only Fields (Do Not Put on Server):**
> - `last_synced_at` on `persons`, `events`, `galleries`, `documentaries`
> - The `local_profiles` SQLite table (`id`, `person_id`, `token`, `updated_at`)
>
> **Inferred Backend Tables:**
> - `users` and `event_rsvps` are inferred from `created_by`, the nested `creator` object, `rsvp_summary`, and `user_rsvp_status` in the Dart models.

```sql
-- 1. Users (Auth & Ownership)
CREATE TABLE users (
    id          BIGSERIAL PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    email       VARCHAR(255) UNIQUE NOT NULL,
    password    VARCHAR(255) NOT NULL,
    created_at  TIMESTAMP NULL,
    updated_at  TIMESTAMP NULL
);

-- 2. Persons (Family Members & Lineage Graph)
CREATE TABLE persons (
    id              BIGSERIAL PRIMARY KEY,
    title           VARCHAR(50) NULL,
    first_name      VARCHAR(100) NOT NULL,
    middle_name     VARCHAR(100) NULL,
    last_name       VARCHAR(100) NOT NULL,
    gender          VARCHAR(20) NOT NULL,                  -- 'male' | 'female' | 'other'
    date_of_birth   VARCHAR(20) NULL,                      -- 'YYYY-MM-DD'
    date_of_death   VARCHAR(20) NULL,                      -- 'YYYY-MM-DD'
    place_of_birth  VARCHAR(255) NULL,
    nationality     VARCHAR(100) NULL,
    state           VARCHAR(100) NULL,
    lga             VARCHAR(100) NULL,
    village         VARCHAR(100) NULL,
    home_address    TEXT NULL,
    current_address TEXT NULL,
    occupation      VARCHAR(255) NULL,
    company         VARCHAR(255) NULL,
    phone           VARCHAR(50) NULL,
    email           VARCHAR(255) NULL,
    religion        VARCHAR(100) NULL,
    tribe           VARCHAR(100) NULL,
    marital_status  VARCHAR(30) NOT NULL,                  -- 'single' | 'married' | 'divorced' | 'widowed' | 'separated'
    blood_group     VARCHAR(10) NULL,
    genotype        VARCHAR(10) NULL,
    biography       TEXT NULL,
    passport        TEXT NULL,                             -- Image URL
    father_id       BIGINT NULL REFERENCES persons(id) ON DELETE SET NULL,
    mother_id       BIGINT NULL REFERENCES persons(id) ON DELETE SET NULL,
    created_by      BIGINT NULL REFERENCES users(id) ON DELETE SET NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'alive',  -- 'alive' | 'dead' | 'unknown'
    created_at      TIMESTAMP NULL,
    updated_at      TIMESTAMP NULL
);

-- 3. Events
CREATE TABLE events (
    id          BIGSERIAL PRIMARY KEY,
    title       VARCHAR(255) NOT NULL,
    type        VARCHAR(50) NOT NULL,                      -- 'reunion' | 'birthday' | 'memorial' | 'celebration' | 'other'
    description TEXT NULL,
    starts_at   TIMESTAMP NOT NULL,
    ends_at     TIMESTAMP NULL,
    location    VARCHAR(255) NULL,
    status      VARCHAR(30) NOT NULL DEFAULT 'scheduled',  -- 'scheduled' | 'completed'
    created_by  BIGINT NULL REFERENCES users(id) ON DELETE SET NULL,
    created_at  TIMESTAMP NOT NULL,
    updated_at  TIMESTAMP NOT NULL
);

-- 4. Event RSVPs
CREATE TABLE event_rsvps (
    id          BIGSERIAL PRIMARY KEY,
    event_id    BIGINT NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    user_id     BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    status      VARCHAR(20) NOT NULL,                      -- 'attending' | 'maybe' | 'declined'
    created_at  TIMESTAMP NULL,
    updated_at  TIMESTAMP NULL,
    UNIQUE (event_id, user_id)
);

-- 5. Galleries
CREATE TABLE galleries (
    id          BIGSERIAL PRIMARY KEY,
    person_id   BIGINT NULL REFERENCES persons(id) ON DELETE SET NULL,
    title       VARCHAR(255) NOT NULL,
    description TEXT NULL,
    cover_photo TEXT NULL,
    photos      JSONB NOT NULL DEFAULT '[]',               -- Array of photo URL strings
    created_at  TIMESTAMP NULL,
    updated_at  TIMESTAMP NULL
);

-- 6. Documentaries
CREATE TABLE documentaries (
    id          BIGSERIAL PRIMARY KEY,
    person_id   BIGINT NULL REFERENCES persons(id) ON DELETE SET NULL,
    title       VARCHAR(255) NOT NULL,
    content     TEXT NULL,
    photos      JSONB NOT NULL DEFAULT '[]',               -- Array of photo URL strings
    video_url   TEXT NULL,
    status      VARCHAR(30) NULL DEFAULT 'published',      -- 'published' | 'draft' | 'archived'
    created_at  TIMESTAMP NULL,
    updated_at  TIMESTAMP NULL
);
```

---

## 6. Phased Implementation Plan

```mermaid
flowchart LR
    P1["Phase 1: Auth & Users"] --> P2["Phase 2: Persons & Tree API"]
    P2 --> P3["Phase 3: Events & RSVPs"]
    P3 --> P4["Phase 4: Galleries & Documentaries"]
    P4 --> P5["Phase 5: Media Upload & Static Features"]
    P5 --> P6["Phase 6: Reconnect Mobile Client"]
```

### Phase 1 — Project Setup & Authentication
- Create database migrations for `users` and Bearer token auth (e.g., Sanctum / JWT).
- Expose `POST /api/login`, `POST /api/register`, and `GET /api/me`.
- Return JSON using standard `{"data": ...}` envelopes and HTTP `422` validation errors formatted as `{"message": "...", "errors": {"field": ["..."]}}`.

### Phase 2 — Persons & Lineage Endpoints
- Implement:
  - `GET /api/persons` with query filters: `page`, `per_page`, `search` (matches name, phone, email), `gender`, `status`, `marital_status`, `state`.
  - `GET /api/persons/{id}` (optionally include `father` and `mother` nested objects).
  - `POST /api/persons`, `PUT /api/persons/{id}`, `DELETE /api/persons/{id}` (protected by Bearer token).
- Enforce unique `phone` / `email` checks so the mobile duplicate-detection flow matches existing family members cleanly.

### Phase 3 — Events & RSVPs Endpoints
- Implement `GET /api/events` supporting `page`, `per_page`, `sort_field`, `sort_direction`, `search`, `type`, `status`.
- Aggregate `event_rsvps` into each event response:
  - `creator`: `{"id", "name", "email"}`
  - `rsvp_summary`: `{"attending", "maybe", "declined", "total"}`
  - `user_rsvp_status`: `"attending" | "maybe" | "declined" | null`
- Add `POST /api/events/{id}/rsvp` if you want mobile users to submit RSVPs live.

### Phase 4 — Galleries & Documentaries Endpoints
- Implement `GET /api/galleries` (`page`, `per_page`, `search`).
- Implement `GET /api/documentaries`, `POST /api/documentaries`, `PUT /api/documentaries/{id}`, `DELETE /api/documentaries/{id}`.
- Return `photos` as a JSON array of public/signed image URLs.

### Phase 5 — File Uploads & Future Dynamic Modules
- Add an image/media upload endpoint (e.g., `POST /api/uploads`) backed by S3/Cloudinary/local storage so passport photos, gallery albums, and documentaries store real hosted URLs.
- *(Optional)* Add backend tables + Drift tables + models for the currently static prototype screens:
  - `family_histories` (`GET /api/histories`)
  - `chat_rooms` & `chat_messages` (`GET/POST /api/chats`)
  - `notifications` (`GET/PATCH /api/notifications`)

### Phase 6 — Reconnect Mobile App to API
- Re-add `dio` + `flutter_dotenv` and an `ApiClient` reading `API_BASE_URL` from `.env`.
- Reconnect `PersonRepository`, `EventRepository`, `GalleryRepository`, and `DocumentaryRepository` to call your API on manual sync and write actions while keeping Drift SQLite as the offline cache.
- Add `<uses-permission android:name="android.permission.INTERNET" />` to `android/app/src/main/AndroidManifest.xml` before building your production APK.
