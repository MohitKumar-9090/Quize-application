class NotificationService {
  bool _enabled = true;

  bool get enabled => _enabled;

  void toggle() {
    _enabled = !_enabled;
  }

  String nextReminderMessage(int streak) {
    if (!_enabled) return 'Notifications paused';
    return 'Protect your $streak day streak with one quick quiz today.';
  }
}
