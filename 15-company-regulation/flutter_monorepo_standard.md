# Flutter Monorepo Standard for AI Builders

## 0. Purpose

This document defines the mandatory engineering standard for generating frontend applications and libraries using Flutter within a single monorepo workspace (typically managed by Melos).

Its purpose is to ensure that all generated Dart packages and Flutter applications are:

- consistent in structure
- easy to understand
- easy to debug
- easy to test
- easy to maintain
- clearly governed by artifacts in the `30-contract` directory
- safe for multi-developer collaboration
- predictable for AI builders such as Antigravity

This document is intended to be read and followed directly by an AI builder. If any generated output conflicts with this standard, this standard takes precedence.

---

## 1. Mandatory Outcomes

Every generated Flutter application or package must satisfy all of the following:

1. It must live inside one shared monorepo workspace (`melos.yaml`).
2. It must explicitly separate runnable applications (`apps/`) from reusable packages (`packages/`).
3. Each application or package must have its own dedicated, self-contained directory containing an isolated `pubspec.yaml`.
4. It must contain source code, tests, local run instructions, debug instructions, and explicit contract references.
5. It must follow standard Dart and Flutter naming conventions.
6. It must follow a consistent internal layered architecture (Clean Architecture: Presentation, Domain, Data).
7. It must reuse common UI components and utility libraries rather than duplicating code across apps.
8. It must explicitly state which parts of the `30-contract` directory govern its API interactions.
9. It must expose predictable build, code generation (`build_runner`), and test commands.

---

## 2. Non-Negotiable Principles

### 2.1 One Workspace
All Flutter applications and shared Dart/Flutter libraries must live in one monorepo workspace managed by tools like Melos.

### 2.2 Applications vs Packages
Applications (`apps/`) should act as composer shells. They initialize configurations, set up routing, inject dependencies, and run the app. Features, business logic, UI components, and state management must reside in isolated packages (`packages/`).

### 2.3 Contracts Are First-Class
Each application/package must reference the exact API contract artifacts from the `30-contract` directory. Generated Dart models (using `json_serializable` and `freezed`) derived from external schemas must be used instead of manually written mappings.

### 2.4 Shared UI Must Be Centralized
Shared design system elements (buttons, typography, colors, theme) must be placed in a central `packages/ui` package and must not be duplicated.

### 2.5 Strict Typing & Sound Null Safety
`dynamic` types are strictly forbidden unless parsing unknown raw JSON. All variables, returns, API responses, and parameters must be strongly typed with strict Null Safety enforced.

### 2.6 State Management Consistency
State must be predictably managed (e.g., using Riverpod, BLoC, or Provider). Business logic must never reside directly inside a UI Widget's `build()` method.

---

## 3. Standard Repository Structure

```text
repo-root/
├─ apps/
│  ├─ customer_app/
│  ├─ driver_app/
│  └─ admin_app/
│
├─ packages/
│  ├─ core/
│  │  ├─ network/
│  │  ├─ routing/
│  │  ├─ error_handling/
│  │  └─ env/
│  │
│  ├─ ui/
│  │  ├─ components/
│  │  ├─ theme/
│  │  └─ assets/
│  │
│  ├─ contracts/
│  │  └─ generated_api_models/
│  │
│  ├─ features/
│  │  ├─ order_tracking/
│  │  ├─ user_profile/
│  │  └─ authentication/
│  │
│  └─ utils/
│     ├─ formatters/
│     └─ validators/
│
├─ melos.yaml
├─ pubspec.yaml
├─ analysis_options.yaml
└─ README.md
```

---

## 4. Allowed Workspace Entities

Only these top-level groupings are allowed:

- `apps/`: Deployable Flutter shell applications (iOS, Android, Web, Desktop).
- `packages/ui/`: Reusable, generic presentational widgets and themes.
- `packages/core/`: Application-wide singleton services, configurations, and core infrastructure (HTTP base clients, local storage adapters).
- `packages/contracts/`: Dart classes generated directly from the central `30-contract` directory / OpenAPI schemas.
- `packages/features/`: Smart, domain-specific modules encapsulating domain, data, and presentation layers for a specific business capability.
- `packages/utils/`: Pure Dart helper functions without Flutter framework UI dependencies.

---

## 5. Naming Standard

### 5.1 Project Directory & Package Naming
Directories and package names inside `pubspec.yaml` must use `snake_case`:
- `apps/customer_app`
- `packages/features/order_tracking`

### 5.2 Dart File Naming
Dart files must always use `snake_case`:
- `user_profile_page.dart`
- `auth_repository.dart`
- `order_entity.dart`

### 5.3 Dart Class Naming
Classes, typedefs, types, and enums must use `PascalCase`:
- `UserProfilePage`
- `AuthRepository`

### 5.4 Variable and Method Naming
Variables, functions, and parameters must use `camelCase`:
- `fetchUserData()`
- `orderList`

---

## 6. Mandatory Structure of Every App Shell

Every generated app inside `apps/` must contain at minimum:

```text
apps/<app_name>/
├─ lib/
│  ├─ main.dart
│  ├─ app.dart
│  ├─ env/
│  │  └─ environment.dart
│  └─ routing/
│     └─ app_router.dart
├─ test/
├─ README.md
├─ pubspec.yaml
└─ analysis_options.yaml (inherits from root)
```

---

## 7. Standard Internal Layout for Features (Clean Architecture)

Features inside `packages/features/` must be completely self-contained and export a defined public API via `lib/<feature_name>.dart`.

```text
packages/features/<feature_name>/
├─ lib/
│  ├─ src/
│  │  ├─ presentation/
│  │  │  ├─ pages/
│  │  │  ├─ widgets/
│  │  │  └─ controllers/ (State Management / ViewModels)
│  │  │
│  │  ├─ domain/
│  │  │  ├─ entities/
│  │  │  └─ repositories/ (Abstract Interfaces)
│  │  │
│  │  └─ data/
│  │     ├─ models/ (DTOs)
│  │     ├─ data_sources/ (Remote / Local APIs)
│  │     └─ repositories/ (Implementation of Domain Interfaces)
│  │
│  └─ <feature_name>.dart (Public exports)
│
├─ test/
│  ├─ presentation/
│  ├─ domain/
│  └─ data/
│
├─ pubspec.yaml
└─ README.md
```

---

## 8. Required Internal Code Layering

Within any feature package, logic must be strictly layered:

### 8.1 Presentation Layer
Contains Flutter UI Widgets (`.dart`). Interacts only with controllers/providers. Must NOT contain business logic or API fetch logic (no direct `http.get` in `onPressed`).

### 8.2 Domain Layer
Pure Dart logic (no Flutter SDK imports if possible). Contains abstract Repository interfaces and core Entities (business models). Represents the rules of the business.

### 8.3 Data Layer
Implements the interfaces defined in the Domain layer. Uses Data Sources (HTTP clients, local DB) and transforms raw Data Models (DTOs) into Domain Entities.

---

## 9. Dependency Direction Rules

The allowed dependency direction is:
- **Apps** may depend on **Features**, **Core**, **UI**, and **Contracts**.
- **Features** may depend on **Core**, **UI**, **Utils**, and **Contracts**.
- **Features** must NEVER depend on **Apps** or other vertically isolated **Features** (unless an explicit domain interface exists in a shared library).
- **Core** and **UI** must be standalone and may only depend on **Utils**.
- **Presentation** (in a feature) depends on **Domain**.
- **Data** (in a feature) depends on **Domain**.
- **Domain** must depend on NOTHING (it is the center of the architecture).

---

## 10. Shared UI Libraries Standard

```text
packages/ui/
```

- Allowed: Buttons, TextFields, Modals, Typography, Theme configurations.
- Forbidden: API calls, Navigation routing, Application-specific state dependencies.

---

## 11. Mandatory README Standard for Every App/Package

Required sections:

```md
# <package_name>

## 1. Purpose
## 2. Platforms (Mobile/Web/Desktop)
## 3. Governing Contracts (API Schemas)
## 4. Responsibilities
## 5. Dependencies
## 6. How to Use (Public API summary)
## 7. Test Strategy
```

---

## 12. Contract Linking Standard

Every frontend service must be strongly typed using the schemas from the `30-contract` directory. 

- Use local packages (e.g., `packages/contracts`) generated from `30-contract` using tools like `json_serializable` and `freezed` to parse API responses reliably.
- Do not map JSON to UI widgets manually without a statically typed Model layer in between.

---

## 13. Required Test Structure

Every package must contain tests inside the `test/` folder that reflect its `lib/` structure:

### 13.1 Unit Tests
- Test pure logic, Domain Entities, Data Sources (with Mocked HTTP clients), and ViewModels/Controllers.
- Use libraries like `mockito` or `mocktail`.

### 13.2 Widget Tests
- Test Presentational widgets in isolation to ensure rendering and interaction logic.

### 13.3 Integration Tests (App level)
- End-to-end tests inside `apps/<app_name>/integration_test/` evaluating complete system workflows.

---

## 14. Configuration & Environment Variables

- Do not hardcode API base URLs, secret keys, or feature flags.
- Use package like `envied` or compile-time `--dart-define` to inject configurations into App shells.

---

## 15. Standard Workspace Commands

Using a monorepo manager (e.g., `melos`), the following scripts must be supported:

- `melos bootstrap` (Fetch all dependencies and link workspace)
- `melos run generate` (Run `build_runner` across all packages requiring code generation)
- `melos run test` (Run unit and widget tests everywhere)
- `melos run analyze` (Run `dart analyze` across all packages)

---

## 16. Forbidden Generation Patterns

AI builders must not do any of the following:

1. Fat Widgets: Building 500+ line UI trees in a single `build()` method. Extract local widgets.
2. Logic in UI: Fetching data, parsing JSON, or business logic directly inside a Widget class.
3. Using `dynamic` for API responses or state.
4. Hardcoding strings and colors inside feature UI instead of using the central `ui` theme or localization files.
5. Duplicating HTTP base client configurations inside multiple feature packages.

---

## 17. Golden Rule for AI Builders

When generating Flutter Dart code, prioritize:

1. Sound Null Safety and Strict Typing.
2. Clean Architecture layer separation (Presentation -> Domain <- Data).
3. Monorepo package extraction.
4. Adherence to centralized contracts and design systems.
5. Predictability over isolated cleverness.

---

## 18. Direct Instruction Block for AI Builders

Use the following instruction block exactly as the operating policy for generation:

```md
Generate Flutter apps and Dart packages only according to these monorepo standards.

1. Use the monorepo package structure. Place runnable shells in `apps/` and business/UI logic in `packages/`.
2. Follow Clean Architecture within packages. Separate Presentation (UI), Domain (Business Logic/Interfaces), and Data (API/Repos).
3. Do NOT put logic, network calls, or state mutations inside a Widget's `build()` method. Use state controllers (e.g., Riverpod/BLoC).
4. Never use the `dynamic` type. Strongly type all API parameters, responses, and state models using tools like `freezed` and `json_serializable`.
5. Use `snake_case` for file/folder names, `PascalCase` for classes, and `camelCase` for methods/variables.
6. Centralize generic UI widgets (Buttons, Colors) into `packages/ui`.
7. Keep Widget files small. Extract complex sub-trees into separate reusable private/public widgets.
8. Colocate tests inside the `test/` directory mimicking the `lib/` directory structure.
9. If uncertain, follow the existing standard structure instead of inventing a new pattern.
```

End of standard.
