# SMART QUIZ MASTER

SMART QUIZ MASTER is a college-level EdTech quiz application built as a polished Flutter frontend with a Java OOP backend-design layer. It is structured for portfolio demos, exhibitions, academic project reviews, and internship interviews.

## What Is Included

- Flutter mobile app with Material 3 light/dark themes
- Splash, onboarding, login, registration, forgot password, and guest mode
- Dashboard with XP, rank, streak, badges, daily challenge, categories, and performance preview
- Quiz engine with difficulty levels, shuffled questions/options, timer, skip, bookmark, and review later
- Question types: MCQ, true/false, fill blank, match following, and image based
- Result analytics with score, accuracy, topic report, improvement graph, strong topics, weak topics, and recommendations
- Gamification with XP, levels, achievements, streaks, badges, and titles
- Daily, weekly, monthly, and category leaderboard views
- Admin panel for question management, category analytics, and result export mock
- Offline/online mode toggle and cached-question service design
- PDF result export and certificate generation text services
- Java OOP architecture using models, interfaces, managers, inheritance, abstraction, encapsulation, and polymorphism
- Database design, UML class diagram, flowchart, navigation flow, and setup instructions

## Folder Structure

```text
.
|-- lib/
|   |-- app/
|   |-- controllers/
|   |-- core/
|   |   |-- constants/
|   |   |-- theme/
|   |   |-- utils/
|   |   `-- widgets/
|   |-- data/
|   |   |-- mock/
|   |   |-- repositories/
|   |   `-- services/
|   |-- models/
|   `-- screens/
|       |-- admin/
|       |-- analytics/
|       |-- auth/
|       |-- home/
|       |-- leaderboard/
|       |-- profile/
|       `-- quiz/
|-- java_backend/
|   `-- src/com/smartquizmaster/
|       |-- app/
|       |-- data/
|       |-- model/
|       `-- service/
|-- docs/
|-- pubspec.yaml
`-- analysis_options.yaml
```

## Architecture

The Flutter side follows a clean MVC-inspired layout:

- `models`: app data models
- `controllers`: presentation and business state
- `data/repositories`: question/user data access
- `data/services`: offline cache, notifications, export helpers
- `screens`: route-level UI
- `core`: shared theme, constants, widgets, utilities

The Java side is a backend design package for academic evaluation. It demonstrates:

- Encapsulation in `User`, `Question`, `PerformanceReport`
- Abstraction through the abstract `Question` class
- Inheritance through `OptionQuestion`, `McqQuestion`, `TrueFalseQuestion`, `ImageQuestion`
- Polymorphism through `Question.evaluate`
- Interfaces through `QuestionBank`, `RewardPolicy`, `RecommendationEngine`, and `Exportable`

## Setup

See [docs/SETUP_INSTRUCTIONS.md](docs/SETUP_INSTRUCTIONS.md) for Flutter and Java commands.

## Documentation

- [Project Documentation](docs/PROJECT_DOCUMENTATION.md)
- [Navigation Flow](docs/NAVIGATION_FLOW.md)
- [Database Design](docs/DATABASE_DESIGN.md)
- [UML Class Diagram](docs/UML_CLASS_DIAGRAM.md)
- [Flowchart](docs/FLOWCHART.md)
