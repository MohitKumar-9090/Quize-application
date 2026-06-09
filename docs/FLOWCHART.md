# Flowchart

```mermaid
flowchart TD
    A[Start App] --> B[Splash Screen]
    B --> C[Onboarding]
    C --> D{Login, Register, or Guest?}
    D -->|Login| E[Authenticate User]
    D -->|Register| F[Create User Profile]
    D -->|Guest| G[Create Guest Session]
    E --> H[Home Dashboard]
    F --> H
    G --> H
    H --> I[Select Category]
    I --> J[Select Difficulty]
    J --> K[Load Cached or Online Questions]
    K --> L[Shuffle Questions and Options]
    L --> M[Start Timer]
    M --> N[Show Question]
    N --> O{User Action}
    O -->|Answer| P[Save Answer]
    O -->|Skip| Q[Mark Skipped]
    O -->|Bookmark| R[Mark Bookmarked]
    O -->|Review Later| S[Mark Review]
    P --> T{More Questions?}
    Q --> T
    S --> T
    R --> N
    T -->|Yes| N
    T -->|No| U[Generate Report]
    U --> V[Calculate XP and Achievements]
    V --> W[Update Leaderboard]
    W --> X[Show Analytics and AI Tips]
    X --> Y[Export PDF or Certificate]
    Y --> Z[End]
```
