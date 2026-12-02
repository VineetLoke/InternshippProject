import 'package:flutter/services.dart';

/// Native Android notification bridge for the temporary-unlock countdown.
class NotificationService {
  NotificationService._();
  static final NotificationService _instance = NotificationService._();
  static NotificationService get instance => _instance;
  static const _channel = MethodChannel('com.example.focus_lock/app_block');

  Future<void> initialize() async {}

  /// Shows a persistent notification with a countdown timer.
  Future<void> showCountdownNotification({
    required String appName,
    required int remainingSeconds,
    required String packageName,
  }) async {
    try {
      await _channel.invokeMethod('showUnlockNotification', {
        'appName': appName,
        'remainingSeconds': remainingSeconds,
        'packageName': packageName,
      });
    } catch (_) {}
  }

  /// Shows a simple notification indicating a blocked app was opened.
  Future<void> showBlockedAppNotification({required String appName}) async {
    try {
      await _channel.invokeMethod('showBlockedAppNotification', {'appName': appName});
    } catch (_) {}
  }

  /// Called when the timer expires to replace the countdown.
  Future<void> showTimerExpiredNotification({required String appName}) async {
    try {
      await _channel.invokeMethod('showUnlockExpiredNotification', {'appName': appName});
    } catch (_) {}
  }

  /// Dismisses the countdown notification.
  Future<void> dismissCountdownNotification() async {
    try {
      await _channel.invokeMethod('dismissUnlockNotification');
    } catch (_) {}
  }
}
