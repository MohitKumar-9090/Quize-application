import 'package:flutter/material.dart';

import '../../models/achievement.dart';
import '../../models/difficulty.dart';
import '../../models/leaderboard_entry.dart';
import '../../models/performance_report.dart';
import '../../models/question.dart';
import '../../models/quiz_category.dart';
import '../../models/user_profile.dart';

class MockData {
  static final user = UserProfile(
    name: 'Aarav Sharma',
    college: 'IBM Academic Partner College',
    department: 'Computer Science',
    email: 'student@smartquiz.edu',
    avatarInitials: 'AS',
    xp: 12840,
    rank: 42,
    streak: 9,
    level: 'Master',
    quizHistory: [
      QuizHistoryItem(
        title: 'Java OOP Essentials',
        score: 86,
        accuracy: 86,
        completedAt: DateTime(2026, 6, 1),
      ),
      QuizHistoryItem(
        title: 'Data Structures Sprint',
        score: 78,
        accuracy: 78,
        completedAt: DateTime(2026, 5, 29),
      ),
      QuizHistoryItem(
        title: 'Aptitude Arena',
        score: 92,
        accuracy: 92,
        completedAt: DateTime(2026, 5, 27),
      ),
    ],
  );

  static const categories = [
    QuizCategory(
      id: 'java',
      title: 'Java OOP',
      description: 'Classes, inheritance, interfaces, polymorphism',
      icon: Icons.code,
      color: Color(0xFF126CFF),
      totalQuestions: 120,
    ),
    QuizCategory(
      id: 'dsa',
      title: 'Data Structures',
      description: 'Arrays, stacks, queues, trees, graphs',
      icon: Icons.account_tree,
      color: Color(0xFF00A88F),
      totalQuestions: 95,
    ),
    QuizCategory(
      id: 'dbms',
      title: 'DBMS',
      description: 'SQL, normalization, transactions, ER design',
      icon: Icons.storage,
      color: Color(0xFFFFB020),
      totalQuestions: 80,
    ),
    QuizCategory(
      id: 'aptitude',
      title: 'Aptitude',
      description: 'Placement-ready reasoning and quant practice',
      icon: Icons.psychology,
      color: Color(0xFFFF4D6D),
      totalQuestions: 140,
    ),
  ];

  static const questions = [
    Question(
      id: 'j1',
      categoryId: 'java',
      topic: 'Encapsulation',
      text: 'Which OOP concept hides internal state and exposes behavior through methods?',
      type: QuestionType.mcq,
      difficulty: Difficulty.easy,
      options: ['Encapsulation', 'Compilation', 'Serialization', 'Recursion'],
      correctAnswer: 'Encapsulation',
      explanation: 'Encapsulation protects object state by keeping fields private and exposing controlled methods.',
      learningTip: 'Remember: data plus behavior inside one guarded class is encapsulation.',
    ),
    Question(
      id: 'j2',
      categoryId: 'java',
      topic: 'Inheritance',
      text: 'True or false: Java supports multiple inheritance through classes.',
      type: QuestionType.trueFalse,
      difficulty: Difficulty.easy,
      options: ['True', 'False'],
      correctAnswer: 'False',
      explanation: 'Java classes support single inheritance. Multiple inheritance behavior is achieved through interfaces.',
      learningTip: 'Use interfaces when multiple capability contracts are needed.',
    ),
    Question(
      id: 'j3',
      categoryId: 'java',
      topic: 'Abstraction',
      text: 'Fill the blank: An abstract class can contain abstract methods and ____ methods.',
      type: QuestionType.fillBlank,
      difficulty: Difficulty.medium,
      options: ['concrete', 'static-only', 'private-only', 'final-only'],
      correctAnswer: 'concrete',
      explanation: 'Abstract classes can define reusable concrete methods along with abstract contracts.',
      learningTip: 'Think of abstract classes as partial blueprints.',
    ),
    Question(
      id: 'j4',
      categoryId: 'java',
      topic: 'Polymorphism',
      text: 'A Parent reference calling overridden Child behavior at runtime demonstrates what?',
      type: QuestionType.mcq,
      difficulty: Difficulty.medium,
      options: ['Runtime polymorphism', 'Method hiding', 'Package locking', 'Static dispatch'],
      correctAnswer: 'Runtime polymorphism',
      explanation: 'Overridden methods are resolved at runtime using the actual object type.',
      learningTip: 'When behavior changes by object instance, think polymorphism.',
    ),
    Question(
      id: 'j5',
      categoryId: 'java',
      topic: 'Interfaces',
      text: 'Match Comparable with its core method.',
      type: QuestionType.matchFollowing,
      difficulty: Difficulty.hard,
      options: ['compareTo', 'clone', 'run', 'accept'],
      correctAnswer: 'compareTo',
      explanation: 'Comparable defines compareTo for natural ordering.',
      learningTip: 'Interface names often point to their single core behavior.',
      matchPairs: {'Comparable': 'compareTo', 'Runnable': 'run'},
    ),
    Question(
      id: 'j6',
      categoryId: 'java',
      topic: 'Class Diagram',
      text: 'In the diagram description, QuizManager depends on QuestionBank. What relationship is this?',
      type: QuestionType.imageBased,
      difficulty: Difficulty.hard,
      options: ['Dependency', 'Inheritance', 'Composition', 'Aggregation'],
      correctAnswer: 'Dependency',
      explanation: 'A manager using an interface service is a dependency relationship.',
      learningTip: 'Dashed arrows in UML usually represent dependencies.',
      imageDescription: 'UML sketch: QuizManager ----> QuestionBank interface.',
    ),
    Question(
      id: 'd1',
      categoryId: 'dsa',
      topic: 'Stacks',
      text: 'Which data structure follows LIFO order?',
      type: QuestionType.mcq,
      difficulty: Difficulty.easy,
      options: ['Stack', 'Queue', 'Tree', 'Graph'],
      correctAnswer: 'Stack',
      explanation: 'A stack removes the most recently inserted item first.',
      learningTip: 'LIFO sounds like a stack of plates.',
    ),
    Question(
      id: 'd2',
      categoryId: 'dsa',
      topic: 'Trees',
      text: 'The top node of a tree is called the ____.',
      type: QuestionType.fillBlank,
      difficulty: Difficulty.medium,
      options: ['root', 'leaf', 'edge', 'height'],
      correctAnswer: 'root',
      explanation: 'Every tree begins from the root node.',
      learningTip: 'Root has no parent in a tree.',
    ),
    Question(
      id: 'db1',
      categoryId: 'dbms',
      topic: 'Normalization',
      text: 'Which normal form removes partial dependency?',
      type: QuestionType.mcq,
      difficulty: Difficulty.medium,
      options: ['2NF', '1NF', '3NF', 'BCNF'],
      correctAnswer: '2NF',
      explanation: 'Second normal form removes partial dependency on composite keys.',
      learningTip: '2NF is about full dependency on the whole key.',
    ),
    Question(
      id: 'a1',
      categoryId: 'aptitude',
      topic: 'Percentages',
      text: 'A score improves from 60 to 75. What is the percentage increase?',
      type: QuestionType.mcq,
      difficulty: Difficulty.easy,
      options: ['25%', '15%', '20%', '30%'],
      correctAnswer: '25%',
      explanation: 'Increase is 15 over original 60, so 15/60 x 100 = 25%.',
      learningTip: 'Percentage increase always divides by the original value.',
    ),
  ];

  static const achievements = [
    Achievement(
      id: 'streak',
      title: 'Streak Hero',
      description: 'Maintain a 7 day learning streak.',
      iconName: 'local_fire_department',
      unlocked: true,
      progress: 1,
    ),
    Achievement(
      id: 'oop',
      title: 'OOP Master',
      description: 'Score 80% or more in Java OOP.',
      iconName: 'military_tech',
      unlocked: true,
      progress: 1,
    ),
    Achievement(
      id: 'grand',
      title: 'Grand Master',
      description: 'Reach 20,000 XP.',
      iconName: 'workspace_premium',
      unlocked: false,
      progress: 0.64,
    ),
  ];

  static const leaderboard = [
    LeaderboardEntry(rank: 1, name: 'Neha Rao', college: 'SJCET', xp: 22010, accuracy: 94, title: 'Grand Master'),
    LeaderboardEntry(rank: 2, name: 'Ishaan Mehta', college: 'MIT', xp: 20980, accuracy: 92, title: 'Expert'),
    LeaderboardEntry(rank: 3, name: 'Sara Khan', college: 'VIT', xp: 19870, accuracy: 91, title: 'Expert'),
    LeaderboardEntry(rank: 42, name: 'Aarav Sharma', college: 'IBM Academic Partner College', xp: 12840, accuracy: 86, title: 'Master'),
  ];

  static final reports = [
    PerformanceReport(
      id: 'r1',
      quizTitle: 'Java OOP Essentials',
      totalQuestions: 20,
      correctAnswers: 17,
      skippedQuestions: 1,
      timeSpent: const Duration(minutes: 12, seconds: 20),
      completedAt: DateTime(2026, 6, 1),
      topicAccuracy: const {
        'Encapsulation': 95,
        'Inheritance': 88,
        'Abstraction': 84,
        'Polymorphism': 72,
        'Interfaces': 64,
      },
      strongTopics: const ['Encapsulation', 'Inheritance'],
      weakTopics: const ['Interfaces', 'Polymorphism'],
      suggestions: const [
        'Revise interface based design with real project examples.',
        'Practice overridden method resolution questions.',
      ],
    ),
  ];
}
