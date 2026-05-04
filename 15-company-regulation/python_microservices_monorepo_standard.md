# Python Microservices Monorepo Standard for AI Builders

## 0. Purpose

This document defines the mandatory engineering standard for generating Python-based microservices in a monorepo, be it managed by Nx.dev or not.

Its purpose is to ensure that all generated services are:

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

Every generated service must satisfy all of the following:

1. It must live inside one Directory/Repo (thus mono repo), be it managed by "Nx.dev" or not. The decision whether to use "Nx.dev" or not is given by the prompt on generation.
2. It must be grouped under a directory by service type.
3. It must have its own dedicated service directory named after the service.
4. It must contain source code, tests, local run instructions, debug instructions, and explicit contract references.
5. It must follow consistent naming conventions.
6. It must follow a consistent internal code layout.
7. It must reuse common libraries rather than duplicating code.
8. It must be easy for any developer to run, debug, and extend.
9. It must explicitly state which parts of the `30-contract` directory govern it.
10. if it is managed by NX, then It must expose predictable Nx targets.

---

## 2. Non-Negotiable Principles

### 2.1 One Workspace

All Python services must live in one Directory/Repo, be it managed by "Nx.dev" or not.

### 2.2 Group by Service Type

Services must be grouped by service type first, then by service name.

### 2.3 One Service = One Self-Contained Directory

Each service must have its own self-contained directory.

### 2.4 Contracts Are First-Class

Each service must clearly reference the exact artifacts in the `30-contract` directory that govern it.

### 2.5 Shared Code Must Be Centralized

Shared utilities, helpers, infrastructure adapters, and common models must be placed in shared libraries under `libs/` and must not be duplicated across services.

### 2.6 Favor Predictability Over Cleverness

The codebase must be boring, readable, and uniform.

### 2.7 Debuggability Is Mandatory

Each service must be easy to debug locally, must expose health signals, and must use structured logging.

---

## 3. Standard Repository Structure

The directory structure for both NX-managed and non-NX-managed must be as follows:

```text
repo-root/
├─ apps/
│  ├─ fastapi/
│  │  ├─ svc-user/
│  │  ├─ svc-order/
│  │  └─ svc-billing/
│  │
│  ├─ workers/
│  │  ├─ worker-email/
│  │  ├─ worker-invoice/
│  │  └─ worker-sync/
│  │
│  ├─ consumers/
│  │  ├─ consumer-order-events/
│  │  └─ consumer-payment-events/
│  │
│  ├─ schedulers/
│  │  ├─ scheduler-daily-report/
│  │  └─ scheduler-cleanup/
│  │
│  └─ gateways/
│     └─ api-gateway/
│
├─ libs/
│  ├─ py/
│  │  ├─ core/
│  │  │  ├─ config/
│  │  │  ├─ logging/
│  │  │  ├─ errors/
│  │  │  ├─ observability/
│  │  │  └─ security/
│  │  │
│  │  ├─ contracts/ # exist only if it is not yet defined in "30-contract/"
│  │  │  ├─ api_models/
│  │  │  ├─ event_models/
│  │  │  └─ schema_tools/
│  │  │
│  │  ├─ persistence/
│  │  │  ├─ postgres/
│  │  │  ├─ redis/
│  │  │  └─ unit_of_work/
│  │  │
│  │  ├─ messaging/
│  │  │  ├─ producer/
│  │  │  ├─ consumer/
│  │  │  ├─ envelope/
│  │  │  └─ retry/
│  │  │
│  │  ├─ testing/
│  │  │  ├─ fixtures/
│  │  │  ├─ factories/
│  │  │  └─ helpers/
│  │  │
│  │  └─ domain/
│  │     ├─ money/
│  │     ├─ ids/
│  │     └─ time/
│
├─ tools/
│  ├─ generators/
│  │  ├─ service-fastapi/
│  │  ├─ service-worker/
│  │  ├─ service-consumer/
│  │  ├─ service-scheduler/
│  │  └─ lib-python/
│  │
│  ├─ standards/
│  │  ├─ templates/
│  │  ├─ checklists/
│  │  └─ prompts/
│  │
│  └─ scripts/
│     ├─ validate_service_structure.py
│     ├─ validate_contract_refs.py
│     └─ bootstrap_local_env.py
│
├─ docs/
│  ├─ engineering-standards/
│  │  ├─ naming.md
│  │  ├─ coding-style.md
│  │  ├─ service-types.md
│  │  ├─ testing-standard.md
│  │  ├─ logging-standard.md
│  │  └─ contract-linking-standard.md
│  │
│  └─ architecture/
│
├─ nx.json # if use Nx.dev
├─ package.json
├─ pnpm-workspace.yaml
├─ pyproject.toml
├─ ruff.toml
├─ mypy.ini
├─ pytest.ini
├─ .editorconfig
├─ .env.example
└─ README.md
```

---

## 4. Allowed Service Types

Only these top-level service groups are allowed under `apps/`:

- `fastapi`
- `workers`
- `consumers`
- `schedulers`
- `gateways`

No other top-level service grouping may be introduced unless the organization standard is updated.

---

## 5. Naming Standard

### 5.1 Service Directory Naming

Service directories must follow this pattern:

```text
apps/<service-type>/<service-name>
```

Examples:

- `apps/fastapi/svc-user`
- `apps/fastapi/svc-order`
- `apps/workers/worker-email`
- `apps/consumers/consumer-order-events`
- `apps/schedulers/scheduler-daily-report`
- `apps/gateways/api-gateway`

### 5.2 Service Name Prefixes

Use these prefixes consistently:

- `svc-` for synchronous API services
- `worker-` for background workers
- `consumer-` for event/message consumers
- `scheduler-` for scheduled jobs
- `gateway-` or `api-gateway` for gateway-style services

### 5.3 Python Package Naming

Python packages must use underscore naming derived from the service directory name.

Example:

- directory: `svc-user`
- package: `svc_user`

Path example:

```text
apps/fastapi/svc-user/src/svc_user/
```

### 5.4 File Naming Standard

Only predictable file names should be used.

Preferred names include:

- `main.py`
- `config.py`
- `dependencies.py`
- `routes.py`
- `schemas.py`
- `service.py`
- `repository.py`
- `models.py`
- `worker.py`
- `consumer.py`
- `health.py`

Avoid vague or creative names such as:

- `helpers_misc.py`
- `bootstrap_v2.py`
- `manager_core_final.py`
- `utils2.py`

---

## 6. Mandatory Structure of Every Service

Every generated service must contain all of the following at minimum:

```text
<service-dir>/
├─ src/
├─ tests/
├─ README.md
├─ Dockerfile
├─ .env.example
├─ project.json
└─ pyproject.toml
```

The service is non-compliant if any of the above are missing.

---

## 7. Standard Internal Layout for FastAPI Services

```text
apps/fastapi/<service-name>/
├─ src/
│  └─ <python_package>/
│     ├─ __init__.py
│     ├─ main.py
│     ├─ config.py
│     ├─ dependencies.py
│     ├─ health.py
│     ├─ api/
│     │  ├─ __init__.py
│     │  ├─ routes.py
│     │  └─ schemas.py
│     ├─ application/
│     │  ├─ __init__.py
│     │  ├─ service.py
│     │  └─ dto.py
│     ├─ domain/
│     │  ├─ __init__.py
│     │  ├─ entities.py
│     │  ├─ value_objects.py
│     │  └─ rules.py
│     ├─ infrastructure/
│     │  ├─ __init__.py
│     │  ├─ repository.py
│     │  ├─ orm_models.py
│     │  └─ clients.py
│     └─ observability/
│        ├─ __init__.py
│        ├─ logging.py
│        └─ tracing.py
│
├─ tests/
│  ├─ unit/
│  ├─ integration/
│  ├─ contract/
│  └─ conftest.py
│
├─ README.md
├─ Dockerfile
├─ .env.example
├─ project.json
└─ pyproject.toml
```

---

## 8. Standard Internal Layout for Workers

```text
apps/workers/<service-name>/
├─ src/
│  └─ <python_package>/
│     ├─ __init__.py
│     ├─ main.py
│     ├─ config.py
│     ├─ worker.py
│     ├─ jobs/
│     │  └─ <job_name>.py
│     ├─ application/
│     ├─ domain/
│     ├─ infrastructure/
│     └─ observability/
│
├─ tests/
│  ├─ unit/
│  ├─ integration/
│  └─ conftest.py
│
├─ README.md
├─ Dockerfile
├─ .env.example
├─ project.json
└─ pyproject.toml
```

---

## 9. Standard Internal Layout for Consumers

```text
apps/consumers/<service-name>/
├─ src/
│  └─ <python_package>/
│     ├─ __init__.py
│     ├─ main.py
│     ├─ config.py
│     ├─ consumer.py
│     ├─ handlers/
│     │  ├─ <event_handler_a>.py
│     │  └─ <event_handler_b>.py
│     ├─ application/
│     ├─ domain/
│     ├─ infrastructure/
│     └─ observability/
│
├─ tests/
│  ├─ unit/
│  ├─ integration/
│  ├─ contract/
│  └─ conftest.py
│
├─ README.md
├─ Dockerfile
├─ .env.example
├─ project.json
└─ pyproject.toml
```

---

## 10. Standard Internal Layout for Schedulers

```text
apps/schedulers/<service-name>/
├─ src/
│  └─ <python_package>/
│     ├─ __init__.py
│     ├─ main.py
│     ├─ config.py
│     ├─ scheduler.py
│     ├─ jobs/
│     │  └─ <scheduled_job>.py
│     ├─ application/
│     ├─ domain/
│     ├─ infrastructure/
│     └─ observability/
│
├─ tests/
│  ├─ unit/
│  ├─ integration/
│  └─ conftest.py
│
├─ README.md
├─ Dockerfile
├─ .env.example
├─ project.json
└─ pyproject.toml
```

---

## 11. Required Internal Code Layering

Within each service, the internal structure must follow these responsibilities.

### 11.1 `api/`

Contains transport-layer concerns only. Examples:

- FastAPI routes
- request/response schemas
- dependency wiring
- HTTP-specific validation

### 11.2 `application/`

Contains use cases and orchestration logic. Examples:

- application services
- workflow coordination
- command handling
- response DTO mapping

### 11.3 `domain/`

Contains core business logic. Examples:

- entities
- value objects
- domain rules
- invariant checks

### 11.4 `infrastructure/`

Contains implementation details for external systems. Examples:

- repositories
- ORM models
- Redis adapters
- HTTP clients
- queue clients

### 11.5 `observability/`

Contains logging, tracing, metrics, and health-related helpers.

---

## 12. Dependency Direction Rules

The allowed dependency direction is:

- `api` may depend on `application`
- `application` may depend on `domain`
- `application` may depend on interfaces or adapters from `infrastructure`
- `infrastructure` may depend on `domain` and shared libs
- `domain` must not depend on FastAPI, database frameworks, queue frameworks, or transport frameworks

Forbidden patterns:

- route handlers containing core business logic
- domain logic depending on FastAPI classes
- message handler callbacks containing all processing logic inline
- direct database logic mixed into API route files

---

## 13. Shared Libraries Standard

All shared reusable code must live under `libs/py/`.

### 13.1 Allowed Shared Library Categories

Recommended structure:

```text
libs/py/core/config
libs/py/core/logging
libs/py/core/errors
libs/py/core/observability
libs/py/core/security
libs/py/contracts/api_models # exist only if it is not yet defined in "30-contract/"
libs/py/contracts/event_models # exist only if it is not yet defined in "30-contract/"
libs/py/contracts/schema_tools # exist only if it is not yet defined in "30-contract/"
libs/py/persistence/postgres
libs/py/persistence/redis
libs/py/persistence/unit_of_work
libs/py/messaging/producer
libs/py/messaging/consumer
libs/py/messaging/envelope
libs/py/messaging/retry
libs/py/testing/fixtures
libs/py/testing/factories
libs/py/testing/helpers
libs/py/domain/money
libs/py/domain/ids
libs/py/domain/time
```

### 13.2 What Must Go Into Shared Libraries

Examples:

- configuration loaders
- structured logging helpers
- common exception hierarchy
- correlation ID utilities
- shared DTO or schema helpers
- event envelope models
- database connection helpers
- common retry/backoff logic
- test fixtures and factories

### 13.3 What Must Not Go Into Shared Libraries

Forbidden examples:

- service-specific business rules
- service-specific database queries
- random `misc` utility folders
- unfinished experiments that do not serve multiple services

---

## 14. Mandatory README Standard for Every Service

Every service must contain a `README.md` that follows the exact same high-level structure.

Required sections:

```md
# <service-name>

## 1. Purpose
## 2. Service Type
## 3. Domain Ownership
## 4. Governing Contracts
## 5. Responsibilities
## 6. Non-Responsibilities
## 7. Dependencies
## 8. Runtime Flow
## 9. Local Development
## 10. Debug Guide
## 11. Test Strategy
## 12. Configuration
## 13. Observability
## 14. Known Extension Points
## 15. Ownership
```

The README must not be placeholder-only. It must contain concrete service-specific guidance.

---

## 15. Contract Linking Standard

Every service README must explicitly identify the exact artifacts from the `30-contract` directory that govern the service.

At minimum, `Governing Contracts` must include:

- service contract path within `30-contract`
- pydantic models path within `30-contract`
- OpenAPI path if the service exposes HTTP APIs
- AsyncAPI or event catalog path if the service publishes or consumes events
- schema path for relevant models
- relevant architecture doc path if one exists

### 15.1 Good Example

```md
## 4. Governing Contracts
- Service contract path: `30-contract/services/svc-user/service.yaml`
- Pydantic models path: `30-contract/schemas/svc-user/*.json`
- OpenAPI path: `30-contract/openapi/svc-user.openapi.yaml`
- Event catalog path: `contracts/events/user-events.asyncapi.yaml`
- Schema path: `contracts/schemas/user/*.json`
- Architecture path: `docs/architecture/services/svc-user.md`
```

### 15.2 Bad Example

```md
## 4. Governing Contracts
See `30-contract` directory for details.
```

The bad example is forbidden.

---

## 16. Required Test Structure

Every service must contain:

```text
tests/
├─ unit/
├─ integration/
├─ contract/
└─ conftest.py
```

If a service type does not use one of the categories heavily, the directory must still exist unless explicitly exempted by organization policy.

### 16.1 Unit Tests

Must verify pure logic and small components without real infrastructure.

### 16.2 Integration Tests

Must verify interaction with infrastructure such as:

- database
- queue
- cache
- external service adapters

### 16.3 Contract Tests

Must verify conformance to the schemas and pydantic models in the `30-contract` directory. Examples:

- API schema conformance
- event payload conformance
- required field compatibility
- endpoint shape compatibility

### 16.4 Minimum Generated Tests

When AI generates a new service, it must generate at least:

- one smoke test
- one happy-path unit test
- one integration test scaffold
- one contract test scaffold
- one fixture or factory example

---

## 17. Debuggability Standard

Every service must be easy to debug by any developer.

### 17.1 Structured Logging

Every log entry must include, where applicable:

- timestamp
- level
- service name
- environment
- correlation ID or request ID
- operation name
- exception details if present

### 17.2 Health Signals

FastAPI services must expose:

- `/health/live`
- `/health/ready`

Workers, consumers, and schedulers must provide:

- startup validation
- dependency readiness checks where applicable
- heartbeat log or metric

### 17.3 One Clear Entrypoint

Each service must have one obvious entrypoint:

- `main.py`

### 17.4 Centralized Configuration

All service runtime configuration must be defined in `config.py` and loaded in one consistent pattern.

### 17.5 Local Reproducibility

The README must clearly explain:

- how to install dependencies
- how to run the service locally
- how to run a single test
- how to attach a debugger
- how to simulate a request, job, or event
- where to inspect logs

---

## 18. Configuration Standard

Each service must include `.env.example` and `config.py`.

Rules:

1. Environment variables must be documented.
2. Config loading must be centralized.
3. Default values must be explicit where safe.
4. Secret values must not be hardcoded.
5. Configuration names should be consistent across services.

Examples of preferred config names:

- `SERVICE_NAME`
- `APP_ENV`
- `LOG_LEVEL`
- `POSTGRES_DSN`
- `REDIS_URL`
- `HTTP_PORT`

---

## 19. Standard Nx Targets for Every Service

If the repo/directory is managed by Nx.dev, then Every service `project.json` must expose consistent target names.

Required targets:

```json
{
  "targets": {
    "lint": {},
    "typecheck": {},
    "test": {},
    "test:unit": {},
    "test:integration": {},
    "test:contract": {},
    "run": {},
    "serve": {},
    "build-image": {},
    "audit-structure": {},
    "audit-contract-links": {}
  }
}
```

The exact executor may vary by implementation, but the target names must stay standardized.

---

## 20. Coding Style Standard

All generated Python services must follow the same coding style.

Mandatory expectations:

- use explicit typing where practical
- use consistent import ordering
- use a consistent formatter and linter setup
- keep functions and modules focused
- do not place business logic in transport-layer files
- use clear exception types
- prefer small, readable functions over large multi-purpose functions
- avoid magic strings and hidden config

Repository-level quality tools should be configured centrally, for example:

- Ruff
- mypy
- pytest
- editorconfig

---

## 21. Forbidden Generation Patterns

AI builders must not do any of the following:

1. Put business logic directly inside FastAPI route handlers.
2. Put all consumer logic inline inside a queue callback.
3. Duplicate config helpers across services.
4. Duplicate logging setup across services.
5. Create vague README files.
6. Omit contract references.
7. Scatter configuration across multiple files with no single source.
8. Invent new directory names when standard ones already exist.
9. Introduce a generic `misc`, `common_stuff`, or `helpers_misc` directory.
10. Mix domain logic with ORM-specific code in the same file without good reason.
11. Use inconsistent service prefixes or naming conventions.
12. Generate a service without tests.
13. Generate a service without a debug guide.
14. Create hidden runtime behavior not documented in README.

---

## 22. Organization-Level Standards Documents

The workspace should contain these standard documents under `docs/engineering-standards/`:

- `naming.md`
- `coding-style.md`
- `service-types.md`
- `testing-standard.md`
- `logging-standard.md`
- `contract-linking-standard.md`

Their purposes are:

### `naming.md`

Defines folder naming, package naming, prefixes, and filename rules.

### `coding-style.md`

Defines linting, typing, formatting, import rules, and error handling rules.

### `service-types.md`

Defines what makes a FastAPI service different from a worker, consumer, scheduler, or gateway.

### `testing-standard.md`

Defines test folder usage, naming conventions, required coverage zones, and fixture rules.

### `logging-standard.md`

Defines required log fields and structured logging rules.

### `contract-linking-standard.md`

Defines how every service must point to contract repo artifacts.

---

## 23. Nx Generator Requirement

When the repo/directory is managed by NX, this standard should be encoded into Nx generators so that both humans and AI use the same scaffolding.

Recommended generators:

- `service-fastapi`
- `service-worker`
- `service-consumer`
- `service-scheduler`
- `lib-python`

Each generator must create compliant structure by default.

---

## 24. Compliance Checklist for Any New Service

A generated service is compliant only if all statements below are true:

- it is placed under `apps/<service-type>/<service-name>`
- it uses the approved naming convention
- it has a dedicated `src/` directory
- it has a dedicated `tests/` directory
- it contains `README.md`
- it contains `Dockerfile`
- it contains `.env.example`
- it contains `project.json`
- it contains `pyproject.toml`
- it uses the standard internal layer layout
- it references the exact `30-contract` paths governing the service
- it uses common shared libraries instead of duplicating code
- if the repo/directory is managed by NX, then it exposes standard Nx targets
- it supports local run and local debug
- it includes unit, integration, and contract test scaffolding
- it includes health and observability patterns

If any item above is false, the generated service is non-compliant.

---

## 25. Golden Rule for AI Builders

When generating any Python microservice inside this workspace, always prioritize:

1. consistency
2. readability
3. contract traceability
4. debuggability
5. testability
6. reuse of shared code

Do not optimize for creativity. Optimize for predictability and maintainability.

---

## 26. Direct Instruction Block for AI Builders

Use the following instruction block exactly as the operating policy for generation:

```md
Generate Python microservices only according to these repository standards.

1. use the monorepo structure already defined.
2. Place services under `apps/<service-type>/<service-name>`.
3. Allowed service types are: `fastapi`, `workers`, `consumers`, `schedulers`, `gateways`.
4. Every service must contain:
   - `src/<python_package>/`
   - `tests/unit`
   - `tests/integration`
   - `tests/contract`
   - `README.md`
   - `Dockerfile`
   - `.env.example`
   - `project.json`
   - `pyproject.toml`
5. Every service README must explicitly reference the exact `30-contract` directory paths governing the service, including:
   - service contract
   - pydantic models path
   - OpenAPI if applicable
   - AsyncAPI or event catalog if applicable
   - schemas
   - relevant architecture documents
6. Use the same internal layering in every service:
   - `api`
   - `application`
   - `domain`
   - `infrastructure`
   - `observability`
7. Shared reusable code must go in `libs/py` and must not be duplicated across services.
8. All services must use consistent naming, file naming, and target naming.
9. All services must support:
   - local run
   - local debug
   - lint
   - typecheck
   - unit test
   - integration test
   - contract test
10. Business logic must not live in route handlers, consumer callbacks, or scheduler entrypoints.
11. Config must be centralized in `config.py`.
12. Structured logging and health signals are mandatory.
13. Prefer readability and debuggability over creativity.
14. If uncertain, follow the existing standard structure instead of inventing a new pattern.
```

---

## 27. Final Enforcement Statement

This file is the canonical generation standard for Python-based microservices in the Nx.dev.

Any AI builder, code generator, or developer must comply with this document when creating or modifying services.

If implementation details are missing, the generator must choose the option that best preserves:

- consistency
- explicit contract traceability
- low cognitive load
- easy onboarding
- easy debugging
- long-term maintainability

End of standard.

