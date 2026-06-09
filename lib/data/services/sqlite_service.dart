import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class SqliteService {
  SqliteService._internal();
  static final SqliteService instance = SqliteService._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'smart_quiz.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  String hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        email TEXT PRIMARY KEY,
        password_hash TEXT,
        name TEXT,
        college TEXT,
        department TEXT,
        xp INTEGER DEFAULT 0,
        rank INTEGER DEFAULT 0,
        streak INTEGER DEFAULT 0,
        level TEXT DEFAULT 'Novice',
        remember_me INTEGER DEFAULT 0,
        is_active_session INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE quiz_history (
        id TEXT PRIMARY KEY,
        user_email TEXT,
        title TEXT,
        score INTEGER,
        accuracy REAL,
        completed_at TEXT,
        FOREIGN KEY (user_email) REFERENCES users (email) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE performance_reports (
        id TEXT PRIMARY KEY,
        user_email TEXT,
        quiz_title TEXT,
        total_questions INTEGER,
        correct_answers INTEGER,
        skipped_questions INTEGER,
        time_spent_seconds INTEGER,
        completed_at TEXT,
        topic_accuracy TEXT,
        strong_topics TEXT,
        weak_topics TEXT,
        suggestions TEXT,
        FOREIGN KEY (user_email) REFERENCES users (email) ON DELETE CASCADE
      )
    ''');

    // Preseed default user: Aarav Sharma
    final demoPasswordHash = hashPassword('smartquiz');
    await db.insert('users', {
      'email': 'student@smartquiz.edu',
      'password_hash': demoPasswordHash,
      'name': 'Aarav Sharma',
      'college': 'IBM Academic Partner College',
      'department': 'Computer Science',
      'xp': 12840,
      'rank': 42,
      'streak': 9,
      'level': 'Master',
      'remember_me': 0,
      'is_active_session': 0,
    });

    // Preseed default quiz history items
    await db.insert('quiz_history', {
      'id': 'h1',
      'user_email': 'student@smartquiz.edu',
      'title': 'Java OOP Essentials',
      'score': 86,
      'accuracy': 86.0,
      'completed_at': DateTime(2026, 6, 1).toIso8601String(),
    });
    await db.insert('quiz_history', {
      'id': 'h2',
      'user_email': 'student@smartquiz.edu',
      'title': 'Data Structures Sprint',
      'score': 78,
      'accuracy': 78.0,
      'completed_at': DateTime(2026, 5, 29).toIso8601String(),
    });
    await db.insert('quiz_history', {
      'id': 'h3',
      'user_email': 'student@smartquiz.edu',
      'title': 'Aptitude Arena',
      'score': 92,
      'accuracy': 92.0,
      'completed_at': DateTime(2026, 5, 27).toIso8601String(),
    });

    // Preseed default performance report
    await db.insert('performance_reports', {
      'id': 'r1',
      'user_email': 'student@smartquiz.edu',
      'quiz_title': 'Java OOP Essentials',
      'total_questions': 20,
      'correct_answers': 17,
      'skipped_questions': 1,
      'time_spent_seconds': 740,
      'completed_at': DateTime(2026, 6, 1).toIso8601String(),
      'topic_accuracy': jsonEncode({
        'Encapsulation': 95.0,
        'Inheritance': 88.0,
        'Abstraction': 84.0,
        'Polymorphism': 72.0,
        'Interfaces': 64.0,
      }),
      'strong_topics': jsonEncode(['Encapsulation', 'Inheritance']),
      'weak_topics': jsonEncode(['Interfaces', 'Polymorphism']),
      'suggestions': jsonEncode([
        'Revise interface based design with real project examples.',
        'Practice overridden method resolution questions.',
      ]),
    });
  }
}
