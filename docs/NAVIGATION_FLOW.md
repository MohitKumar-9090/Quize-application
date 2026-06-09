# Navigation Flow

```text
Splash Screen
  |
  v
Onboarding
  |-- Guest Mode ----------------------.
  |                                    |
  |-- Login -- Forgot Password         |
  |     |                              |
  |     v                              |
  |   Home Shell <---------------------'
  |     |-- Dashboard
  |     |     |-- Quiz Categories
  |     |           |-- Quiz Screen
  |     |                 |-- Result Screen
  |     |
  |     |-- Analytics
  |     |-- Leaderboard
  |     |-- Profile
  |     |     |-- PDF Export
  |     |     |-- Certificate Text
  |     |
  |     `-- Admin Panel
  |
  `-- Registration -- Home Shell
```

## Primary User Journey

1. Learner opens the app.
2. Splash transitions into onboarding.
3. Learner logs in, registers, or continues as guest.
4. Dashboard shows progress and daily challenge.
5. Learner selects a category and difficulty.
6. Quiz starts with timer, shuffled options, bookmark, skip, and review controls.
7. Result screen shows score, accuracy, topic report, strengths, weak areas, and recommendations.
8. Profile stores history and exposes export/certificate actions.
