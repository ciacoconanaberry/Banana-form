# GForm Runtime Contract Repository

This repository contains the authoritative contracts, schemas, and documentation for the GForm Runtime MVP v1.0.

## Repository Structure

- `00_context/`: High-level system overview and goals.
- `01_use_cases/`: Functional catalog and business flows.
- `02_domain/`: Domain entities and value objects.
- `03_boundaries/`: System and component boundaries.
- `04_contracts/`: OpenAPI specs and integration policies.
- `05_schemas/`: JSON Schemas for all data entities.
- `06_examples/`: Realistic request/response payloads.
- `07_build_instructions/`: Guidelines for implementation agents.
- `08_validation/`: Checklists and test vectors.
- `09_generated_models/`: Canonical Pydantic v2 models.
- `10_decisions/`: Architecture Decision Records (ADRs).

## Key Principles

1. **Contract-First**: Derive all implementation from these documents.
2. **Pydantic-First**: Canonical Python models are provided for the backend.
3. **Source of Truth**: 
   1. PRD + SAD
   2. JSON Schema
   3. OpenAPI
   4. Pydantic Models

## Usage
Implementation agents should start by reading `07_build_instructions/ai_build_instructions.md`.
