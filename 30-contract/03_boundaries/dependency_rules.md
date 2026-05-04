# Dependency Rules

To ensure a clean and maintainable architecture, the following dependency rules apply:

## 1. Boundary Independence
- The **Surveyor App** must not know about the internal implementation of the **API Gateway** (e.g., that it uses FastAPI). It only knows the REST contract.
- The **API Gateway** must not know about the **Surveyor App's** UI state (e.g., multi-section progress). It only receives final submission payloads.

## 2. Inward Dependency (Onion Architecture)
- **Domain Entities** and **Schemas** (30-contract) have **ZERO** external dependencies. They are the core.
- **Services** depend on **Domain Entities**.
- **Controllers** (API Routes) depend on **Services**.
- **Infrastructure** (LocalStorage, HttpClient) are at the outermost edge and depend on **Services**.

## 3. Forbidden Dependencies
- No direct communication between **Surveyor App** and **Google Forms** (must go through Gateway).
- No business logic in the **Presentation Layer** (must be in Providers/Services).
- No hard-coded credentials in the **Frontend**; must be requested/received from the Gateway.
