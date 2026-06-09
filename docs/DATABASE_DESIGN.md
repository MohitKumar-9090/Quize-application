# Database Design

This project currently uses mock repositories, but the schema below is ready for Firebase, SQLite, PostgreSQL, MySQL, or a Spring Boot backend.

## Users

| Field | Type | Notes |
| --- | --- | --- |
| id | string | Primary key |
| name | string | Learner name |
| email | string | Unique |
| profile_picture_url | string | Optional |
| college | string | College name |
| department | string | Department name |
| xp | int | Gamification points |
| streak | int | Daily learning streak |
| level | string | Beginner, Learner, Expert, Master, Grand Master |
| created_at | datetime | Account creation |

## Categories

| Field | Type | Notes |
| --- | --- | --- |
| id | string | Primary key |
| title | string | Category name |
| description | string | Category summary |
| icon | string | UI icon name |
| color | string | Hex color |

## Questions

| Field | Type | Notes |
| --- | --- | --- |
| id | string | Primary key |
| category_id | string | Foreign key |
| topic | string | Topic analytics key |
| question_type | enum | MCQ, TRUE_FALSE, FILL_BLANK, MATCH, IMAGE |
| difficulty | enum | EASY, MEDIUM, HARD |
| text | text | Question content |
| options_json | json | Option list |
| correct_answer | string | Correct value |
| image_url | string | Optional image-based question media |
| match_pairs_json | json | Optional match-pair data |
| explanation | text | AI-ready explanation |
| learning_tip | text | Suggested revision tip |
| points | int | Score value |

## Quizzes

| Field | Type | Notes |
| --- | --- | --- |
| id | string | Primary key |
| user_id | string | Foreign key |
| category_id | string | Foreign key |
| difficulty | enum | EASY, MEDIUM, HARD |
| started_at | datetime | Quiz start |
| completed_at | datetime | Quiz end |
| score | int | Earned score |
| accuracy | decimal | Percent accuracy |
| time_spent_seconds | int | Time analysis |

## Quiz Answers

| Field | Type | Notes |
| --- | --- | --- |
| id | string | Primary key |
| quiz_id | string | Foreign key |
| question_id | string | Foreign key |
| selected_answer | string | User response |
| is_correct | boolean | Evaluation result |
| skipped | boolean | Skip marker |
| bookmarked | boolean | Bookmark marker |
| review_later | boolean | Review marker |

## Leaderboard

| Field | Type | Notes |
| --- | --- | --- |
| id | string | Primary key |
| user_id | string | Foreign key |
| period | enum | DAILY, WEEKLY, MONTHLY, CATEGORY |
| category_id | string | Optional |
| xp | int | Ranking score |
| accuracy | decimal | Tie breaker |
| rank | int | Computed rank |

## Achievements

| Field | Type | Notes |
| --- | --- | --- |
| id | string | Primary key |
| title | string | Badge title |
| description | text | Badge criteria |
| required_xp | int | Optional |
| required_streak | int | Optional |

## User Achievements

| Field | Type | Notes |
| --- | --- | --- |
| user_id | string | Foreign key |
| achievement_id | string | Foreign key |
| unlocked_at | datetime | Award time |

## Performance Reports

| Field | Type | Notes |
| --- | --- | --- |
| id | string | Primary key |
| user_id | string | Foreign key |
| quiz_id | string | Foreign key |
| topic_accuracy_json | json | Topic-wise analytics |
| strong_topics_json | json | Strengths |
| weak_topics_json | json | Improvement areas |
| recommendations_json | json | AI-ready study plan |
