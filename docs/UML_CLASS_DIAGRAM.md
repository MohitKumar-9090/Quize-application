# UML Class Diagram

```mermaid
classDiagram
    class User {
      -String id
      -String name
      -String email
      -int xp
      -int streak
      +addXp(int points)
      +incrementStreak()
      +addReport(PerformanceReport report)
    }

    class Question {
      <<abstract>>
      -String id
      -String categoryId
      -String topic
      -Difficulty difficulty
      -QuestionType type
      +evaluate(String answer) boolean
    }

    class OptionQuestion {
      <<abstract>>
      -List~String~ options
      -String correctAnswer
      +evaluate(String answer) boolean
    }

    class McqQuestion
    class TrueFalseQuestion
    class FillBlankQuestion
    class MatchQuestion
    class ImageQuestion

    class Quiz {
      -String id
      -String title
      -List~Question~ questions
      +getQuestions()
    }

    class PerformanceReport {
      -int totalQuestions
      -int correctAnswers
      -Map~String,Double~ topicAccuracy
      +getAccuracy() double
      +getScore() int
    }

    class QuestionBank {
      <<interface>>
      +findQuestions(String categoryId, Difficulty difficulty)
      +search(String keyword)
      +save(Question question)
      +delete(String questionId)
    }

    class RecommendationEngine {
      <<interface>>
      +explainWrongAnswer(Question question)
      +buildStudyPlan(List weakTopics)
    }

    class QuizManager {
      -QuestionBank questionBank
      -AnalyticsManager analyticsManager
      +createQuiz(String categoryId, Difficulty difficulty, int limit)
      +finishQuiz(Quiz quiz, Map answers, int skippedQuestions)
    }

    class AnalyticsManager {
      +buildReport(Quiz quiz, Map answers, int skippedQuestions)
    }

    class AchievementManager {
      +calculateXp(PerformanceReport report)
      +evaluate(User user, PerformanceReport report)
    }

    class LeaderboardManager {
      +record(User user, double latestAccuracy)
      +top(int limit)
    }

    class AIRecommendationManager {
      +explainWrongAnswer(Question question)
      +buildStudyPlan(List weakTopics)
      +futureGeminiPrompt(Question question)
    }

    Question <|-- OptionQuestion
    Question <|-- FillBlankQuestion
    Question <|-- MatchQuestion
    OptionQuestion <|-- McqQuestion
    OptionQuestion <|-- TrueFalseQuestion
    OptionQuestion <|-- ImageQuestion
    Quiz o-- Question
    User o-- PerformanceReport
    QuizManager --> QuestionBank
    QuizManager --> AnalyticsManager
    AnalyticsManager --> PerformanceReport
    AchievementManager --> User
    LeaderboardManager --> User
    AIRecommendationManager ..|> RecommendationEngine
```
