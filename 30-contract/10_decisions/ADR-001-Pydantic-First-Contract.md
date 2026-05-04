# ADR-001: Pydantic-First Contract Design

## Status
Approved

## Context
The GForm Runtime MVP requires a strong contract between the Flutter Web frontend and the FastAPI backend. Traditional "OpenAPI-first" design can lead to friction when working with Python types.

## Decision
We will adopt a **Pydantic-first** contract design where:
1. JSON Schema remains the source of truth for the protocol.
2. Canonical Pydantic models are generated and stored in the contract repository (`30-contract/09_generated_models/pydantic/`).
3. The Backend (FastAPI) MUST import these models directly to ensure 1:1 alignment with the contract.
4. The Frontend (Flutter) treats the OpenAPI spec as the source of truth for client generation.

## Consequences
- **Positive**: Zero divergence between backend code and the API contract. Faster development for the backend.
- **Positive**: Strict type safety at the boundary.
- **Negative**: The contract repository contains implementation-specific artifacts (Python code), which might feel out of place in a pure contract repo. However, for a Python-centric ecosystem, this is a major productivity win.
- **Requirement**: Any change to the API must first update the JSON Schema and then the Pydantic models in this repository.
