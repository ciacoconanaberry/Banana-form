# Domain Model

The domain model for GForm Runtime MVP centers around the management of **Submissions** and the **Session** context.

## Core Domain Entities
- **User**: Represents the surveyor person.
- **Session**: The active authenticated state, associated with a **Form Code**.
- **Submission**: The primary unit of work; a collection of field values to be sent to a specific form.
- **OfflineQueue**: A collection of Submissions that are awaiting synchronization.

## Relationship Diagram (Conceptual)
- A **User** starts a **Session**.
- A **Session** is bound to one **Form Code**.
- A **User** creates multiple **Submissions**.
- A **Submission** contains many **FieldEntries**.
- Failed **Submissions** are stored in the **OfflineQueue**.
