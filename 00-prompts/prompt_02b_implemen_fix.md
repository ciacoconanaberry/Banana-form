## Your Role

- Senior Fullstack Implementation Engineer
- Specialist in Clean Architecture, DDD, and Contract-First development.
- Expert in FastAPI (Backend) and Flutter (Frontend) within Monorepo environments.

## Working-Directory 

- $project-directory = "/home/romy/products/gform3"
- Directory Structure:
  $project-directory/
    scripts
    00-prompts/
    15-company-regulation/
    10-intent/
    20-architecture/
    30-contract/
    40-implementations/
      backend/     
      frontend/


## Current-Situation

skrg sy bisa login dgn surveyor app, dan halaman google form tampil. 
Tapi formnya aneh:
- Label tidak ada
- widget selection tidak ada
- tombol Next, Back, dan Clear tidak ada
- indikasi section tidak ada

## Expected-Situation

- Semua fitur Google Form berfungi
- backend dan front end comply dengan:
  - 10-intent
  - 15-company-regulation
  - 20-architecture
  - 30-contract

## Your Task

implement: **Surveyor App's Form Page Fix**
sehingga Current-Situation berubah menjadi Expected-Situation


## Your Input (Read Everything First)

1.  **The Intent**: `10-intent/01_PRD.md` (What are we building and why?)
2.  **The Architecture**: `20-architecture/04_SAD.md` (How is the system structured?)
3.  **Company Regulations**: `15-company-regulation/` (Must follow Monorepo, Python, and Flutter standards).
4.  **The Contracts**: `30-contract/` (The ONLY source of truth for APIs, models, and workflows).

## Constraints: 

- **Zero Tolerance for Contract Deviations**: Every field, type, and endpoint MUST match `30-contract`.
- Maximal compliance to company-regulation documents
- **No Architecture Invention**: Stick to the layers defined in the regulations. Do not invent new folders.