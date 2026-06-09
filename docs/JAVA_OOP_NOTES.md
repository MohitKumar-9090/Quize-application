# Java OOP Notes

## Encapsulation

Model fields are private and accessed through getters or domain methods. For example, `User.addXp` controls XP updates and automatically updates the learner title.

## Abstraction

`Question` is an abstract class. It defines common fields and the abstract `evaluate` method while leaving the answer-checking behavior to specialized question types.

## Inheritance

`OptionQuestion` extends `Question`. `McqQuestion`, `TrueFalseQuestion`, and `ImageQuestion` extend `OptionQuestion`.

## Polymorphism

`QuizManager` and `AnalyticsManager` work with the `Question` type. At runtime, each question evaluates itself according to its real subclass.

## Interfaces

Interfaces define backend contracts:

- `QuestionBank`
- `RewardPolicy`
- `RecommendationEngine`
- `Exportable`

This keeps the design ready for future database, Spring Boot, Firebase, or AI integrations.
