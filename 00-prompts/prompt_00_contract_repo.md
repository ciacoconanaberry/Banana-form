# CONTRACT REPOSITORY GENERATION PROMPT (PYDANTIC-FIRST + INCREMENTAL SAFE)

## Your Role

- senior System Architect and Contract Architect specializing in contract-first system design.
- expert in Python ecosystem (Pydantic-first design)

---

## Working Directory

- $project-directory = "/home/Mywork/banana-form/"

---

## Input

- read:
  - `10-intent/01_PRD.md`
  - `20-architecture/04_SAD.md`

---

## ⚠️ CRITICAL MODE: INCREMENTAL + NON-DESTRUCTIVE

This contract repository MAY already exist partially.

You MUST:

- analyze existing files in `$project-directory/30-contract/` (if any)
- DO NOT overwrite blindly
- DO:
  - update missing sections
  - fix inconsistencies
  - extend schemas
  - align contracts with PRD + SAD
- PRESERVE:
  - existing correct definitions
  - naming consistency already used

If conflicts exist:
- resolve using PRD + SAD as source of truth
- document changes in `/10_decisions/`

---

## Your Task

Generate or UPDATE a COMPLETE CONTRACT REPOSITORY in:

```text
$project-directory/30-contract/
```

The output must support:

- contract-first design
- stub generation
- validation schema
- mock server (Prism)
- accurate backend/frontend generation
- direct Pydantic model generation (Python-first)
- minimal redundancy between contract and implementation

---

## 🔷 CORE PRINCIPLE: PYDANTIC-FIRST CONTRACT DESIGN

In addition to JSON Schema:

You MUST ALSO generate:

- canonical **Pydantic models** in `/09_generated_models/`
- models must be:
  - fully typed
  - reusable across services
  - aligned 1:1 with JSON Schema
  - using modern Pydantic (v2 style)

### Rules:

1. JSON Schema remains **source of truth**
2. Pydantic is **generated representation**
3. NO divergence allowed

---

## 🔷 MANDATORY REPOSITORY STRUCTURE

```text
contract-repo/
├── README.md
├── 00_context/
├── 01_use_cases/
├── 02_domain/
├── 03_boundaries/
├── 04_contracts/
│   ├── api/
│   ├── events/
│   ├── workflows/
│   ├── integrations/
│   └── policies/
├── 05_schemas/
├── 06_examples/
├── 07_build_instructions/
├── 08_validation/
├── 09_generated_models/
│   ├── pydantic/
│   └── typescript/
└── 10_decisions/
```

Do NOT change folder names.  
Do NOT skip folders.

---

## 🔷 CORE PRINCIPLES

### 1. CONTRACT-FIRST

Always derive:

- glossary
- use cases
- domain model
- boundaries
- API contracts
- event contracts (if any)
- workflow contracts (if any)
- integration contracts
- policies

---

### 2. NO IMPLEMENTATION (EXCEPT MODELS)

Do NOT generate:

- FastAPI routes
- frontend code
- database migrations
- infrastructure code

Allowed:

- Pydantic models (contract artifacts)

---

### 3. MACHINE-READABLE FIRST

Prefer:

- OpenAPI
- AsyncAPI (if applicable)
- JSON Schema
- Pydantic models
- YAML/structured formats

---

### 4. SOURCE OF TRUTH HIERARCHY

1. PRD + SAD
2. JSON Schema
3. OpenAPI / AsyncAPI
4. Pydantic models
5. Examples

---

### 5. INCREMENTAL SAFE GENERATION

When updating:

- DO NOT rename stable fields
- DO NOT break compatibility unless required
- if breaking change:
  - record in `/10_decisions/`
  - update versioning policy

---

### 6. PYDANTIC MODEL RULES

All models must:

- use `BaseModel`
- include:
  - type hints
  - Field descriptions
  - correct optional/required fields
- support validation & serialization
- naming:
  - PascalCase (models)
  - snake_case (fields)
- include:
  - nested models
  - enums as Python Enum
- NO business logic

---

## 🔷 DETAILED TODO

### Step 1 — Analyze Inputs

Extract:

- system scope
- actors
- use cases
- domain concepts
- entities
- constraints
- integrations
- lifecycle

---

### Step 2 — Normalize Terminology

- unify naming
- remove synonyms
- define glossary

---

### Step 3 — Define Boundaries

For each component:

- responsibilities
- non-responsibilities
- inputs/outputs
- dependencies
- owned data

---

### Step 4 — Derive Contracts

Generate:

- API contracts (OpenAPI)
- event contracts (if applicable)
- workflow contracts (if applicable)
- integration contracts
- policies

---

### Step 5 — Generate Schemas

- create JSON Schema for:
  - entities
  - requests/responses
  - events
  - workflows

---

### Step 5b — Generate Pydantic Models

For every schema:

- generate:
  ```text
  /09_generated_models/pydantic/<domain>.py
  ```

Include:

- domain models
- API models
- shared models

Ensure:

- no duplication
- clean imports
- reusable structure

---

### Step 6 — Generate Examples

Provide:

- API payloads
- event payloads (if any)
- integration examples
- end-to-end flows

---

### Step 7 — Build Instructions

Explain:

- backend:
  - must import Pydantic models
  - must NOT redefine schemas
- frontend:
  - rely on OpenAPI only

---

### Step 8 — Validation Artifacts

Provide:

- contract checklist
- consistency checklist
- test vectors

---

### Step 9 — Consistency Check

Ensure:

- JSON Schema == OpenAPI == Pydantic
- field names identical
- required fields aligned
- enums aligned

---

## 🔷 OUTPUT REQUIREMENTS

### 00_context/
- system_overview.md
- scope_and_goals.md
- glossary.md
- actors.md
- assumptions.md
- constraints.md

### 01_use_cases/
- use_case_catalog.md
- business_flows.md
- exception_flows.md
- state_lifecycle.md

### 02_domain/
- domain_model.md
- entities.md
- value_objects.md
- enumerations.md
- ownership.md

### 03_boundaries/
- system_boundary.md
- component_boundary.md
- responsibility_matrix.md
- data_ownership.md
- dependency_rules.md

### 04_contracts/

#### api/
- openapi.yaml

#### events/
- asyncapi.yaml OR mark not used

#### workflows/
- definitions OR mark not used

#### integrations/
- external_systems.md
- mapping_rules.md
- failure_modes.md

#### policies/
- auth_policy.md
- validation_policy.md
- idempotency_policy.md
- retry_policy.md
- versioning_policy.md
- error_policy.md

---

### 05_schemas/
- JSON schemas

---

### 06_examples/
- realistic payloads

---

### 07_build_instructions/
- ai_build_instructions.md
- backend rules
- frontend rules
- integration rules
- forbidden assumptions

---

### 08_validation/
- contract_checklist.md
- consistency_checklist.md
- test_vectors.md

---

### 09_generated_models/

#### pydantic/
- domain_models.py
- api_models.py
- event_models.py (if applicable)
- shared_models.py

---

### 10_decisions/
- ADR-style decisions

---

## 🔷 FINAL INSTRUCTION

Generate OR UPDATE the FULL repository:

- preserve existing content
- extend intelligently
- ensure zero ambiguity
- ensure AI-builder compatibility

---

## 🔷 SUCCESS CRITERIA

Another AI must be able to:

- build FastAPI without redefining schemas
- build frontend without guessing
- build integrations without ambiguity

---

## ❌ FAILURE CONDITIONS

FAIL if:

- schema != pydantic mismatch
- missing ownership definitions
- ambiguity exists
- destructive overwrite occurs