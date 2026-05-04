# Ionic React Monorepo Standard for AI Builders

## 0. Purpose

This document defines the mandatory engineering standard for generating frontend applications using Ionic React within a single monorepo workspace (e.g., Nx).

Its purpose is to ensure that all generated applications and libraries are:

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

Every generated application or library must satisfy all of the following:

1. It must live inside one shared monorepo workspace.
2. It must explicitly separate end-user applications from reusable libraries.
3. Each application must have its own dedicated self-contained directory.
4. It must contain source code, tests, local run instructions, debug instructions, and explicit contract references.
5. It must follow consistent frontend naming conventions.
6. It must follow a consistent internal layout emphasizing separation of Presentational UI, StateHooks, and API Services.
7. It must reuse common UI components and utility libraries rather than duplicating code across apps.
8. It must be easy for any developer to run, debug, and extend.
9. It must explicitly state which parts of the `30-contract` directory govern its API interactions.
10. It must expose predictable build, serve, and test targets.

---

## 2. Non-Negotiable Principles

### 2.1 One Workspace
All frontend applications (Customer App, Driver App, Admin Dashboard, etc.) and shared libraries must live in one monorepo workspace.

### 2.2 Applications vs Libraries
Applications (`apps/`) should be kept as thin as possible, primarily acting as composers of features. Business logic, UI components, and state management should largely reside in shared or feature-specific libraries (`libs/`).

### 2.3 Contracts Are First-Class
Each application must clearly reference the exact API/Socket contract artifacts from the `30-contract` directory that govern it. Generated types must be used, preventing manually duplicated TypeScript interfaces for API responses.

### 2.4 Shared UI Must Be Centralized
Shared design system components (buttons, cards, inputs) must be placed in a central `libs/ui` library and must not be duplicated across apps.

### 2.5 Strict Typing
`any` type usage is strictly forbidden. All components, props, hooks, and services must be strongly typed using TypeScript.

### 2.6 Debuggability Is Mandatory
Frontend implementations must support React DevTools and provide structured error handling and console tracing.

---

## 3. Standard Repository Structure

```text
repo-root/
├─ apps/
│  ├─ customer-mobile/
│  ├─ driver-mobile/
│  ├─ merchant-web/
│  └─ admin-dashboard/
│
├─ libs/
│  ├─ ui/
│  │  ├─ components/
│  │  ├─ theme/
│  │  └─ icons/
│  │
│  ├─ core/
│  │  ├─ auth/
│  │  ├─ http-client/
│  │  ├─ error-handling/
│  │  └─ environment/
│  │
│  ├─ contracts/
│  │  ├─ generated-api/
│  │  └─ websocket-events/
│  │
│  ├─ features/
│  │  ├─ order-tracking/
│  │  ├─ user-profile/
│  │  └─ checkout-flow/
│  │
│  └─ utils/
│     ├─ formatting/
│     ├─ validation/
│     └─ storage/
│
├─ tools/
│  ├─ generators/
│  │  ├─ ionic-react-app/
│  │  ├─ react-component/
│  │  └─ feature-lib/
│  │
│  └─ scripts/
│     ├─ generate-api-types.sh
│     └─ bootstrap.sh
│
├─ docs/
│  ├─ engineering-standards/
│  │  ├─ naming.md
│  │  ├─ state-management.md
│  │  ├─ testing-standard.md
│  │  └─ ui-components.md
│  │
│  └─ architecture/
│
├─ nx.json
├─ package.json
├─ tsconfig.base.json
├─ .eslintrc.json
├─ .prettierrc
└─ README.md
```

---

## 4. Allowed Workspace Entities

Only these top-level groupings are allowed:

- `apps/`: Deployable Ionic React applications (iOS, Android, Web).
- `libs/ui/`: Reusable, generic presentational components (dumb components).
- `libs/core/`: Application-wide singleton services, interactors, and baseline configs (HTTP clients, Auth contexts).
- `libs/contracts/`: TypeScript interfaces and API schemas generated from the central `30-contract` directory.
- `libs/features/`: Smart, domain-specific modules that bundle UI, state, and services together.
- `libs/utils/`: Pure functions and helpers.

---

## 5. Naming Standard

### 5.1 Project Directory Naming
Project directories must use `kebab-case`:
- `apps/customer-mobile`
- `libs/features/order-tracking`

### 5.2 React Component Naming
React components and their files must use `PascalCase`:
- `UserProfile.tsx`
- `OrderCard.tsx`

### 5.3 Hooks Naming
Custom React hooks must use `camelCase` and start with `use`:
- `useOrderTracking.ts`
- `useAuthContext.ts`

### 5.4 File Naming Standard
- Component files: `<ComponentName>.tsx` (e.g., `PaymentForm.tsx`)
- CSS/Styling: `<ComponentName>.module.css` (or `.scss`)
- Test files: `<ComponentName>.spec.tsx` or `<ComponentName>.test.tsx`
- Hooks files: `<hookName>.ts` (e.g., `useCart.ts`)
- Utility/Service files: `<utility-name>.ts` (e.g., `api-client.ts`)

---

## 6. Mandatory Structure of Every App

Every generated app must contain at minimum:

```text
apps/<app-name>/
├─ src/
│  ├─ App.tsx
│  ├─ main.tsx
│  ├─ theme/
│  │  └─ variables.css
│  ├─ pages/
│  ├─ assets/
│  └─ environments/
│     ├─ environment.ts
│     └─ environment.prod.ts
├─ public/
├─ tests/
│  └─ e2e/
├─ README.md
├─ project.json
├─ tsconfig.app.json
└─ vite.config.ts (or corresponding bundler config)
```

---

## 7. Standard Internal Layout for Features

Features must be self-contained and expose clear entry points.

```text
libs/features/<feature-name>/
├─ src/
│  ├─ index.ts (Public API exporting UI components and custom hooks)
│  ├─ components/ (Presentational sub-components)
│  │  ├─ FeatureCard.tsx
│  │  └─ FeatureCard.spec.tsx
│  ├─ hooks/ (State and logic)
│  │  ├─ useFeatureLogic.ts
│  │  └─ useFeatureLogic.spec.ts
│  ├─ services/ (API interaction)
│  │  └─ feature.api.ts
│  └─ store/ (Local state slices if applicable)
│     └─ featureStore.ts
├─ README.md
├─ project.json
└─ tsconfig.lib.json
```

---

## 8. Required Internal Code Layering (Separation of Concerns)

Within any complex component or feature, logic must be layered:

### 8.1 Presentation (UI) Layer
Contains dumb components (`.tsx`). Returns Ionic components and HTML elements. It passes down props and handles UI events. It must NOT contain API fetch logic.

### 8.2 Container / Hook Binding Layer
Smart components or page components. They import hooks, pass state to presentation components, and wire up callbacks. 

### 8.3 State & Logic Layer (Hooks)
Custom hooks (`use...`) orchestrate state manipulation (e.g., `useState`, `useEffect`, `useQuery`). This layer manages the loading, error, and data states.

### 8.4 Service Layer
Standard TypeScript functions (`.ts`) that use Axios or fetch to call the backend. Always use generated contract types.

---

## 9. Dependency Direction Rules

The allowed dependency direction is:
- **Apps** may depend on **Features**, **Core**, **UI**, **Utils**, and **Contracts**.
- **Features** may depend on **Core**, **UI**, **Utils**, and **Contracts**.
- **Features** must NEVER depend on **Apps** or other strictly isolated **Features** (unless an explicit shared interface is specified).
- **Core** may depend on **Utils** and **Contracts**.
- **UI** must be standalone and may only depend on **Utils**.
- **Contracts** must not depend on any application code.

Forbidden patterns:
- Circular dependencies between libraries.
- Importing from `apps/` into `libs/`.

---

## 10. Shared UI Libraries Standard

All shared styling and generic components must live in `libs/ui`.

### 10.1 Allowed UI Components
- Buttons, Inputs, Dialogs, Spinners, generic Cards.
- Theme files (Ionic CSS variables, standard color palettes).

### 10.2 Forbidden in UI Libraries
- Any component that fetches its own data from an API.
- Any component that relies on application-specific global state.

---

## 11. Mandatory README Standard for Every App/Lib

Required sections:

```md
# <app-or-lib-name>

## 1. Purpose
## 2. Target Platforms (iOS/Android/Web)
## 3. Governing Contracts (API/WebSocket routes consumed)
## 4. Responsibilities
## 5. Dependencies
## 6. Local Development
## 7. Configuration (.env requirements)
## 8. Test Strategy
```

---

## 12. Contract Linking Standard

Every frontend service or API call must be strictly typed using schemas from the shared `30-contract` directory.

- Do not manually duplicate types like `UserResponse` or `OrderDto`. 
- Import them directly from `@workspace/contracts` or equivalent library folder.
- If endpoints change, the frontend build should fail via TypeScript type checking.

---

## 13. Required Test Structure

### 13.1 Unit & Component Tests
- Colocate `.spec.tsx` or `.test.tsx` alongside their respective source files.
- Favor testing component behavior (React Testing Library) over implementation details.
- Mock external services and contract endpoints.

### 13.2 E2E Tests
- Provide an E2E testing standard (e.g., Cypress or Playwright) inside `apps/<app-name>/tests/e2e/`.

---

## 14. Configuration & Environment Variables

- Do not hardcode API basenames or secret keys.
- Use `environments/environment.ts` for app-level configurations.
- Ensure Vite/Webpack automatically replaces environment variables correctly per target.

---

## 15. Standard Target Names

Every `project.json` must expose standard target names to be predictable:

```json
{
  "targets": {
    "serve": {},
    "build": {},
    "lint": {},
    "test": {},
    "e2e": {},
    "sync": {},  // For Ionic Capacitor sync
    "cap": {}    // For running capacitor commands
  }
}
```

---

## 16. Forbidden Generation Patterns

AI builders must not do any of the following:

1. Create "Fat Components": Components over 300 lines of code doing fetching, state, and UI.
2. Put `fetch` or `axios` calls directly inside a `useEffect` within a presentational `<Div>` component. Extract to hooks/services.
3. Use `any` for API responses or component Props.
4. Hardcode colors instead of using CSS Variables and the Ionic `theme/variables.css`.
5. Duplicate generic models or interfaces that already exist in `libs/contracts`.
6. Tightly couple `capacitor` plugins into generic UI components (abstract native calls into `core` or `features`).

---

## 17. Golden Rule for AI Builders

When generating Ionic React Code, prioritize:

1. Strict TypeScript usage.
2. Separation of Hooks and UI.
3. Component reusability.
4. Adherence to API Contracts.
5. Predictability over isolated cleverness.

---

## 18. Direct Instruction Block for AI Builders

Use the following instruction block exactly as the operating policy for generation:

```md
Generate Ionic React apps and components only according to these monorepo standards.

1. Use the Nx monorepo structure. Place apps in `apps/` and libraries in `libs/`.
2. Ensure strict separation of concerns: UI logic goes in React Components (`.tsx`), State/Business logic goes in Custom Hooks (`use*.ts`), and API requests go in Services (`*.api.ts`).
3. Never use the `any` type. Always type Props, State, and API Responses.
4. Refer to `libs/contracts` for data models instead of redefining interfaces.
5. Use `PascalCase` for Components and `camelCase` for Hooks.
6. Centralize generic UI components into `libs/ui`. Don't redefine basic buttons or inputs per feature.
7. Avoid fat components. Break down long components into logical smaller pieces.
8. Follow Ionic conventions and use Ionic framework components (`IonButton`, `IonPage`, etc.) correctly.
9. Colocate `.spec.tsx` tests alongside components.
10. If uncertain, follow the existing standard structure instead of inventing a new pattern.
```

End of standard.
