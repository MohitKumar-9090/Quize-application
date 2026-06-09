# Project Documentation

## Project Title

SMART QUIZ MASTER

## Objective

Create a premium intelligent quiz platform for college learners with modern UI, gamification, analytics, AI-ready recommendations, and a Java OOP backend design that clearly demonstrates software engineering concepts.

## Main Modules

### Authentication

Screens include splash, onboarding, login, registration, forgot password, and guest mode. The current implementation uses a mock repository so the project can run immediately without a server.

### Dashboard

The dashboard presents learner identity, XP points, current rank, streak, level, daily challenge, quiz categories, weekly performance, and achievements.

### Quiz System

The quiz controller supports:

- Easy, medium, and hard difficulty levels
- Random question selection
- Option shuffle
- Timer
- Skip question
- Bookmark question
- Review later
- Auto progress to results

### Analytics

The analytics module calculates:

- Score
- Accuracy
- Time spent
- Strong topics
- Weak topics
- Topic-wise report
- Improvement trend
- Study recommendations

### Gamification

Gamification features include XP, learner titles, streaks, achievements, badges, and leaderboard placement.

### Leaderboard

The leaderboard supports daily, weekly, monthly, and category ranking states.

### Admin Panel

The admin panel includes question search, add-question mock flow, delete-question flow, category counts, and CSV export text.

### AI-Ready Features

`AIRecommendationController` in Flutter and `AIRecommendationManager` in Java provide explanation, learning tip, suggested topic, and a future Gemini prompt hook.

## Future Enhancements

- Firebase or Spring Boot API integration
- Gemini API question generation
- Real PDF/certificate file generation
- Push notifications
- Cloud leaderboard
- SQLite/Hive offline cache
- Role-based admin authentication
