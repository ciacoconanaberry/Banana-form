# Consistency Checklist

This checklist ensures that the Contract Repository itself is internally consistent.

## 1. Schema Alignment
- [ ] `05_schemas/` match the definitions in `04_contracts/api/openapi.yaml`.
- [ ] `06_examples/` validate successfully against `05_schemas/`.
- [ ] `09_generated_models/pydantic/` match `05_schemas/` exactly.

## 2. Documentation Alignment
- [ ] Glossary terms are used consistently across all `.md` files.
- [ ] Use cases in `01_use_cases/` cover all functional requirements in the PRD.
- [ ] Boundaries in `03_boundaries/` align with the architecture in the SAD.

## 3. Formatting
- [ ] All JSON files are pretty-printed with 2-space indentation.
- [ ] All Markdown files have a single `H1` header.
- [ ] Relative links between documentation files are functional.
