# GForm Runtime Frontend

This is the frontend monorepo for the GForm Runtime system.

## Structure
- `apps/`: Runnable Flutter web applications.
    - `surveyor_webapp/`: Main app for field surveyors.
- `packages/`: Reusable Dart/Flutter packages.
    - `core/`: Infrastructure and state management.
    - `ui/`: Design system and common widgets.
    - `contracts/`: Dart models generated from schemas.

## Local Development
1. Bootstrap dependencies:
   ```bash
   cd apps/surveyor_webapp
   flutter pub get
   ```
2. Run Surveyor Web App:
   ```bash
   flutter run -d chrome
   ```
