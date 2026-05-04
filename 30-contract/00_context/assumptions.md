# Assumptions

1. **Connectivity**: It is assumed that users will have *some* connectivity at least once every 24 hours to sync data and refresh auth tokens.
2. **Device Capability**: Mobile devices used by surveyors are assumed to have a functioning rear camera and modern browser support (Chrome 90+).
3. **Google Forms Stability**: The Google Forms backend is assumed to be stable and the `formResponse` endpoint structure remains consistent.
4. **User Training**: Surveyors are assumed to have basic familiarity with smartphone operation and camera-based scanning.
5. **Data Volume**: Individual form submissions are small enough to be safely stored in browser LocalStorage (typically 5MB limit).
6. **Authentication**: A single shared user credential (`jaja`/`jakarta`) is sufficient for the initial MVP validation.
