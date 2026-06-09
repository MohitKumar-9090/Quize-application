import 'package:flutter/foundation.dart';
import '../data/repositories/user_repository.dart';
import '../data/services/sqlite_service.dart';
import '../models/user_profile.dart';

class AuthController extends ChangeNotifier {
  AuthController(this._userRepository);

  final UserRepository _userRepository;
  UserProfile? _currentUser;
  bool _guestMode = false;

  UserProfile? get currentUser => _currentUser;
  bool get isGuestMode => _guestMode;
  bool get isAuthenticated => _currentUser != null || _guestMode;

  Future<bool> checkAutoLogin() async {
    try {
      final db = await SqliteService.instance.database;
      final List<Map<String, dynamic>> maps = await db.query(
        'users',
        where: 'is_active_session = 1 AND remember_me = 1',
        limit: 1,
      );
      if (maps.isNotEmpty) {
        final email = maps.first['email'] as String;
        _guestMode = false;
        _currentUser = await _userRepository.loadProfileFromDb(email);
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Auto login check failed: $e');
    }
    return false;
  }

  Future<bool> login(String email, String password, {bool rememberMe = false}) async {
    try {
      final db = await SqliteService.instance.database;
      final hash = SqliteService.instance.hashPassword(password);
      final cleanedEmail = email.trim().toLowerCase();

      final List<Map<String, dynamic>> maps = await db.query(
        'users',
        where: 'email = ? AND password_hash = ?',
        whereArgs: [cleanedEmail, hash],
        limit: 1,
      );

      if (maps.isEmpty) {
        return false;
      }

      await db.update(
        'users',
        {
          'remember_me': rememberMe ? 1 : 0,
          'is_active_session': 1,
        },
        where: 'email = ?',
        whereArgs: [cleanedEmail],
      );

      _guestMode = false;
      _currentUser = await _userRepository.loadProfileFromDb(cleanedEmail);
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Login failed: $e');
      return false;
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String college,
    required String department,
    required String password,
  }) async {
    try {
      final db = await SqliteService.instance.database;
      final cleanedEmail = email.trim().toLowerCase();

      // Check if user already exists
      final List<Map<String, dynamic>> maps = await db.query(
        'users',
        where: 'email = ?',
        whereArgs: [cleanedEmail],
        limit: 1,
      );
      if (maps.isNotEmpty) {
        return false;
      }

      final hash = SqliteService.instance.hashPassword(password);

      final parts = name.trim().split(' ');
      String initials = '';
      if (parts.isNotEmpty && parts.first.isNotEmpty) {
        initials += parts.first[0].toUpperCase();
        if (parts.length > 1 && parts.last.isNotEmpty) {
          initials += parts.last[0].toUpperCase();
        }
      }
      if (initials.isEmpty) initials = 'U';

      await db.insert('users', {
        'email': cleanedEmail,
        'password_hash': hash,
        'name': name.trim(),
        'college': college.trim(),
        'department': department.trim(),
        'xp': 0,
        'rank': 100,
        'streak': 0,
        'level': 'Beginner',
        'remember_me': 0,
        'is_active_session': 1,
      });

      _guestMode = false;
      _currentUser = UserProfile(
        name: name.trim(),
        college: college.trim(),
        department: department.trim(),
        email: cleanedEmail,
        avatarInitials: initials,
        xp: 0,
        rank: 100,
        streak: 0,
        level: 'Beginner',
        quizHistory: const [],
      );
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Registration failed: $e');
      return false;
    }
  }

  void continueAsGuest() {
    _guestMode = true;
    _currentUser = const UserProfile(
      name: 'Guest User',
      college: 'Public Sandbox',
      department: 'General Studies',
      email: 'guest@smartquiz.edu',
      avatarInitials: 'GU',
      xp: 0,
      rank: 999,
      streak: 0,
      level: 'Guest',
      quizHistory: [],
    );
    notifyListeners();
  }

  Future<void> reloadCurrentUser() async {
    if (_currentUser != null && !_guestMode) {
      _currentUser = await _userRepository.loadProfileFromDb(_currentUser!.email);
      notifyListeners();
    }
  }

  void updateCurrentUser(UserProfile profile) {
    _currentUser = profile;
    notifyListeners();
  }

  Future<void> logout() async {
    try {
      if (_currentUser != null && !_guestMode) {
        final db = await SqliteService.instance.database;
        await db.update(
          'users',
          {
            'is_active_session': 0,
            'remember_me': 0,
          },
          where: 'email = ?',
          whereArgs: [_currentUser!.email],
        );
      }
    } catch (e) {
      debugPrint('Logout database update failed: $e');
    } finally {
      _guestMode = false;
      _currentUser = null;
      notifyListeners();
    }
  }
}
