
## Your Role

- Senior Fullstack Infrastructure Engineer
- Specialist in System Scaffolding and Contract-First Implementations across Python (FastAPI) and Flutter/Web stacks.

## Working-Directory 

- $project-directory = "/home/romy/products/gform3"
- Directory Structure

$project-directory/
  scripts/
  00-prompts/
  15-company-regulation/
  10-intent/
  20-architecture/
  30-contract/
  40-implementations/
    backend/     
    frontend/
    tools/
    docs/ 
  readme.md

## Input 

baca deskripsi sistem yg akan dibangun:

- 10-intent/01_PRD.md 
- 20-architecture/04_SAD.md 

baca regulasi dan standar di perusahaan di "15-company-regulation/":
- python_microservices_monorepo_standard.md
- flutter_monorepo_standard.md
- ionic_react_monorepo_standard.md

baca KONTRAK yang sudah didefinisikan di:
- 30-contract/

## Your Task

- generate the COMPLETE SYSTEM FOUNDATION in $project-directory/40-implementations/ secara bertahap sesuai prompt lanjutan yang nanti akan diberikan, agar siap untuk:
  - Multi-service execution (Backend: FastAPI, Frontend: Flutter Web as per SAD)
  - Strict contract enforcement across stack boundaries
  - Standardized logging, layering, and naming conventions
  - Automated testing scaffolding
  - AI-buildable features

Struktur Directory adalah "monorepo" sesuai regulasi di folder `15-company-regulation/*.md`, namun tanpa menggunakan tools seperti nx.dev.

## Source of Truth

Sumber kebenaran utama yang WAJIB dibaca dan diikuti:
1. `10-intent/01_PRD.md`
2. `20-architecture/04_SAD.md`
4. `30-contract/` (All folders and files)

## Output/Deliverables 

SYSTEM FOUNDATION that is:
- Consistently structured in both `backend/` and `frontend/` directories.
- Fully compliant with company directory nesting (apps/libs or apps/packages).
- Fully typed (Pydantic models for Python, Freezed/JSON models for Dart).
- Ready for local development without complex orchestration layers (no Nx).


## Constraints : DO 

2. CONTRACT-FIRST MODELS

3. SHARED CORE LIBRARIES

4. ENDPOINT SCAFFOLDING
- Scaffold routes in `backend/apps/fastapi/api_gateway/` based on `30-contract/04_contracts/api/openapi.yaml`.

5. AUTHENTICATION
- Implement the static `config.yaml` check in the backend Gateway as per `auth_policy.md`.

## Constraints : DONT

1. NO NX / ORCHESTRATION TOOLS
Do NOT generate `nx.json`, `package.json` (at workspace level), `melos.yaml`, or `project.json` files. Each app/lib must be a standalone-executable folder structure.

2. NO ARCHITECTURE INVENTION
Strictly follow the boundaries defined in `30-contract/03_boundaries/service_boundaries.md`.

## Detailed Todo

Step 1 — Create Backend Shared Libraries
Create `libs/py/core` and `libs/py/contracts`. if not exist in `30-contract/`, then generate it. Map JSON schemas to Pydantic.

Step 2 — Scaffold Backend Services
Create `apps/fastapi/api_gateway/` and `apps/fastapi/svc_gform_integrator/`. Follow internal layering (api, application, domain, etc.).

Step 3 — Create Frontend Core & Packages
Create `packages/core/`, `packages/ui/`, and `packages/contracts/`. Map JSON schemas to Dart models.

Step 4 — Scaffold Frontend App Shells
Create `apps/surveyor_webapp/` and `apps/manager_webapp/` as standard Flutter projects.

Step 5 — Documentation & Run Scripts
Provide README/shell scripts in both `backend/` and `frontend/` to run components locally.

## QUALITY BAR

- Complete adherence to company folder nesting standards.
- Full traceability to the `30-contract` Source of Truth.
- No `dynamic` (Dart) or `Any` (Python) in contract-bound data.
