import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../../app/app_state.dart';
import '../../models/achievement.dart';
import '../../models/performance_report.dart';
import '../../models/user_profile.dart';
import '../mock/mock_data.dart';
import '../services/sqlite_service.dart';

class UserRepository {
  List<PerformanceReport> _cachedReports = [];

  // Read current profile from AppState.authController.currentUser
  UserProfile getProfile() {
    final user = AppState.authController.currentUser;
    if (user != null) {
      return user;
    }
    return MockData.user;
  }

  // Load a full UserProfile from database (including quiz history)
  Future<UserProfile> loadProfileFromDb(String email) async {
    try {
      final db = await SqliteService.instance.database;
      final List<Map<String, dynamic>> userMaps = await db.query(
        'users',
        where: 'email = ?',
        whereArgs: [email],
        limit: 1,
      );

      if (userMaps.isEmpty) {
        return MockData.user;
      }

      final userMap = userMaps.first;

      // Load quiz history
      final List<Map<String, dynamic>> historyMaps = await db.query(
        'quiz_history',
        where: 'user_email = ?',
        whereArgs: [email],
        orderBy: 'completed_at DESC',
      );

      final history = historyMaps.map((map) {
        return QuizHistoryItem(
          title: map['title'] as String,
          score: map['score'] as int,
          accuracy: (map['accuracy'] as num).toDouble(),
          completedAt: DateTime.parse(map['completed_at'] as String),
        );
      }).toList();

      // Load and cache reports
      await loadReportsFromDb(email);

      // Determine initials
      final name = userMap['name'] as String;
      final parts = name.trim().split(' ');
      String initials = '';
      if (parts.isNotEmpty && parts.first.isNotEmpty) {
        initials += parts.first[0].toUpperCase();
        if (parts.length > 1 && parts.last.isNotEmpty) {
          initials += parts.last[0].toUpperCase();
        }
      }
      if (initials.isEmpty) initials = 'U';

      return UserProfile(
        name: name,
        college: userMap['college'] as String,
        department: userMap['department'] as String,
        email: email,
        avatarInitials: initials,
        xp: userMap['xp'] as int,
        rank: userMap['rank'] as int,
        streak: userMap['streak'] as int,
        level: userMap['level'] as String,
        quizHistory: history,
      );
    } catch (e) {
      debugPrint('Load profile failed: $e');
      return MockData.user;
    }
  }

  // Get achievements dynamically based on currently logged-in user profile
  List<Achievement> getAchievements() {
    final user = getProfile();
    
    // Fallback if guest or default seed
    final oopComplete = user.quizHistory.any((h) => h.title.contains('Java OOP') && h.accuracy >= 80);
    final streakComplete = user.streak >= 7;
    final grandComplete = user.xp >= 20000;
    
    return [
      Achievement(
        id: 'streak',
        title: 'Streak Hero',
        description: 'Maintain a 7 day learning streak.',
        iconName: 'local_fire_department',
        unlocked: streakComplete,
        progress: (user.streak / 7.0).clamp(0.0, 1.0),
      ),
      Achievement(
        id: 'oop',
        title: 'OOP Master',
        description: 'Score 80% or more in Java OOP.',
        iconName: 'military_tech',
        unlocked: oopComplete,
        progress: oopComplete ? 1.0 : 0.0,
      ),
      Achievement(
        id: 'grand',
        title: 'Grand Master',
        description: 'Reach 20,000 XP.',
        iconName: 'workspace_premium',
        unlocked: grandComplete,
        progress: (user.xp / 20000.0).clamp(0.0, 1.0),
      ),
    ];
  }

  // Get reports from SQLite
  List<PerformanceReport> getReports() {
    return _cachedReports.isNotEmpty ? _cachedReports : List.unmodifiable(MockData.reports);
  }

  // Load and cache reports
  Future<void> loadReportsFromDb(String email) async {
    try {
      final db = await SqliteService.instance.database;
      final List<Map<String, dynamic>> maps = await db.query(
        'performance_reports',
        where: 'user_email = ?',
        whereArgs: [email],
        orderBy: 'completed_at DESC',
      );

      _cachedReports = maps.map((map) {
        return PerformanceReport(
          id: map['id'] as String,
          quizTitle: map['quiz_title'] as String,
          totalQuestions: map['total_questions'] as int,
          correctAnswers: map['correct_answers'] as int,
          skippedQuestions: map['skipped_questions'] as int,
          timeSpent: Duration(seconds: map['time_spent_seconds'] as int),
          completedAt: DateTime.parse(map['completed_at'] as String),
          topicAccuracy: Map<String, double>.from(
            (jsonDecode(map['topic_accuracy'] as String) as Map).map(
              (k, v) => MapEntry(k as String, (v as num).toDouble()),
            ),
          ),
          strongTopics: List<String>.from(jsonDecode(map['strong_topics'] as String) as List),
          weakTopics: List<String>.from(jsonDecode(map['weak_topics'] as String) as List),
          suggestions: List<String>.from(jsonDecode(map['suggestions'] as String) as List),
        );
      }).toList();
    } catch (e) {
      debugPrint('Load reports failed: $e');
      _cachedReports = [];
    }
  }

  // Update profile name
  Future<bool> updateName(String email, String newName) async {
    try {
      final db = await SqliteService.instance.database;
      await db.update(
        'users',
        {'name': newName.trim()},
        where: 'email = ?',
        whereArgs: [email],
      );
      await AppState.authController.reloadCurrentUser();
      return true;
    } catch (e) {
      debugPrint('Update name failed: $e');
      return false;
    }
  }

  // Change password
  Future<bool> changePassword(String email, String currentPassword, String newPassword) async {
    try {
      final db = await SqliteService.instance.database;
      final currentHash = SqliteService.instance.hashPassword(currentPassword);
      
      final List<Map<String, dynamic>> maps = await db.query(
        'users',
        where: 'email = ? AND password_hash = ?',
        whereArgs: [email, currentHash],
        limit: 1,
      );

      if (maps.isEmpty) {
        return false; // current password mismatch
      }

      final newHash = SqliteService.instance.hashPassword(newPassword);
      await db.update(
        'users',
        {'password_hash': newHash},
        where: 'email = ?',
        whereArgs: [email],
      );
      return true;
    } catch (e) {
      debugPrint('Change password failed: $e');
      return false;
    }
  }

  // Check email exists for local recovery
  Future<bool> checkEmailExists(String email) async {
    try {
      final db = await SqliteService.instance.database;
      final List<Map<String, dynamic>> maps = await db.query(
        'users',
        where: 'email = ?',
        whereArgs: [email.trim().toLowerCase()],
        limit: 1,
      );
      return maps.isNotEmpty;
    } catch (e) {
      debugPrint('Check email failed: $e');
      return false;
    }
  }

  // Reset password (local recovery)
  Future<bool> resetPassword(String email, String newPassword) async {
    try {
      final db = await SqliteService.instance.database;
      final hash = SqliteService.instance.hashPassword(newPassword);
      await db.update(
        'users',
        {'password_hash': hash},
        where: 'email = ?',
        whereArgs: [email.trim().toLowerCase()],
      );
      return true;
    } catch (e) {
      debugPrint('Reset password failed: $e');
      return false;
    }
  }

  // Add quiz result
  Future<void> addQuizResult(String email, PerformanceReport report) async {
    if (AppState.authController.isGuestMode) {
      // For guest, insert to cached reports list in memory so it shows up in profile/analytics
      final newReport = PerformanceReport(
        id: report.id,
        quizTitle: report.quizTitle,
        totalQuestions: report.totalQuestions,
        correctAnswers: report.correctAnswers,
        skippedQuestions: report.skippedQuestions,
        timeSpent: report.timeSpent,
        completedAt: report.completedAt,
        topicAccuracy: report.topicAccuracy,
        strongTopics: report.strongTopics,
        weakTopics: report.weakTopics,
        suggestions: report.suggestions,
      );
      _cachedReports.insert(0, newReport);
      
      // Update in-memory guest profile quiz history
      final guest = AppState.authController.currentUser;
      if (guest != null) {
        final updatedHistory = List<QuizHistoryItem>.from(guest.quizHistory)
          ..insert(
            0,
            QuizHistoryItem(
              title: report.quizTitle,
              score: report.score,
              accuracy: report.accuracy,
              completedAt: report.completedAt,
            ),
          );
        // Force replace guest profile with updated history in AuthController
        final updatedGuest = UserProfile(
          name: guest.name,
          college: guest.college,
          department: guest.department,
          email: guest.email,
          avatarInitials: guest.avatarInitials,
          xp: guest.xp + report.score,
          rank: guest.rank,
          streak: guest.streak + 1,
          level: guest.level,
          quizHistory: updatedHistory,
        );
        AppState.authController.updateCurrentUser(updatedGuest);
      }
      return;
    }

    try {
      final db = await SqliteService.instance.database;
      
      // Save to quiz_history
      await db.insert('quiz_history', {
        'id': report.id,
        'user_email': email,
        'title': report.quizTitle,
        'score': report.score,
        'accuracy': report.accuracy,
        'completed_at': report.completedAt.toIso8601String(),
      });

      // Save to performance_reports
      await db.insert('performance_reports', {
        'id': report.id,
        'user_email': email,
        'quiz_title': report.quizTitle,
        'total_questions': report.totalQuestions,
        'correct_answers': report.correctAnswers,
        'skipped_questions': report.skippedQuestions,
        'time_spent_seconds': report.timeSpent.inSeconds,
        'completed_at': report.completedAt.toIso8601String(),
        'topic_accuracy': jsonEncode(report.topicAccuracy),
        'strong_topics': jsonEncode(report.strongTopics),
        'weak_topics': jsonEncode(report.weakTopics),
        'suggestions': jsonEncode(report.suggestions),
      });

      // Fetch current user details to update XP and streak
      final List<Map<String, dynamic>> userMaps = await db.query(
        'users',
        columns: ['xp', 'streak'],
        where: 'email = ?',
        whereArgs: [email],
        limit: 1,
      );

      if (userMaps.isNotEmpty) {
        final currentXp = userMaps.first['xp'] as int;
        final currentStreak = userMaps.first['streak'] as int;

        final newXp = currentXp + report.score;
        final newStreak = currentStreak + 1;

        String newLevel = 'Beginner';
        if (newXp >= 20000) {
          newLevel = 'Grand Master';
        } else if (newXp >= 12000) {
          newLevel = 'Master';
        } else if (newXp >= 5000) {
          newLevel = 'Expert';
        } else if (newXp >= 1500) {
          newLevel = 'Competitor';
        }

        await db.update(
          'users',
          {
            'xp': newXp,
            'streak': newStreak,
            'level': newLevel,
          },
          where: 'email = ?',
          whereArgs: [email],
        );
      }

      await loadReportsFromDb(email);
      await AppState.authController.reloadCurrentUser();
    } catch (e) {
      debugPrint('Save quiz result failed: $e');
    }
  }
}
