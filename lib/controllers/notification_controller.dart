import 'package:flutter/foundation.dart';

import '../models/notification_model.dart';
import '../services/mock_notification_service.dart';

/// Filter options for the Notifications inbox.
enum NotificationFilter { all, unread }

/// Preference toggle keys for [NotificationPreferencesScreen].
enum NotificationPreferenceKey {
  inAppPush,
  emailDigest,
  criticalDispatch,
  taskAssigned,
  taskStatusChanged,
  projectUpdates,
  companyInvitations,
  upcomingDeadlines,
  generalAnnouncements,
  nightShiftSuppression,
}

/// Manages notifications feed, filtering, read/unread state, and preferences.
class NotificationController extends ChangeNotifier {
  final MockNotificationService _service;

  NotificationController({MockNotificationService? service})
      : _service = service ?? MockNotificationService() {
    _notifications.addAll(_service.getNotifications());
    _preferences = _service.getDefaultPreferences();
  }

  final List<NotificationModel> _notifications = [];
  NotificationFilter _filter = NotificationFilter.all;
  late NotificationPreferencesModel _preferences;

  NotificationFilter get filter => _filter;
  NotificationPreferencesModel get preferences => _preferences;

  List<NotificationModel> get allNotifications =>
      List.unmodifiable(_notifications);

  List<NotificationModel> get filteredNotifications {
    if (_filter == NotificationFilter.unread) {
      return _notifications.where((n) => n.isUnread).toList();
    }
    return List.unmodifiable(_notifications);
  }

  int get totalCount => _notifications.length;
  int get unreadCount => _notifications.where((n) => n.isUnread).length;

  NotificationModel? getById(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    return index == -1 ? null : _notifications[index];
  }

  void setFilter(NotificationFilter nextFilter) {
    if (_filter == nextFilter) return;
    _filter = nextFilter;
    notifyListeners();
  }

  void markAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index == -1 || !_notifications[index].isUnread) return;
    _notifications[index] = _notifications[index].copyWith(isUnread: false);
    notifyListeners();
  }

  void toggleReadStatus(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index == -1) return;
    _notifications[index] = _notifications[index].copyWith(
      isUnread: !_notifications[index].isUnread,
    );
    notifyListeners();
  }

  void markAllAsRead() {
    var changed = false;
    for (var i = 0; i < _notifications.length; i++) {
      if (_notifications[i].isUnread) {
        _notifications[i] = _notifications[i].copyWith(isUnread: false);
        changed = true;
      }
    }
    if (changed) notifyListeners();
  }

  void respondToInvite(String id, {required bool accept}) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index == -1) return;
    _notifications[index] = _notifications[index].copyWith(
      isUnread: false,
      inviteAccepted: accept,
      clearInviteActions: true,
    );
    notifyListeners();
  }

  void clearAllNotifications() {
    _notifications.clear();
    notifyListeners();
  }

  void restoreSampleNotifications() {
    _notifications
      ..clear()
      ..addAll(_service.getNotifications());
    _filter = NotificationFilter.all;
    notifyListeners();
  }

  void togglePreference(NotificationPreferenceKey key) {
    switch (key) {
      case NotificationPreferenceKey.inAppPush:
        _preferences = _preferences.copyWith(inAppPush: !_preferences.inAppPush);
      case NotificationPreferenceKey.emailDigest:
        _preferences =
            _preferences.copyWith(emailDigest: !_preferences.emailDigest);
      case NotificationPreferenceKey.criticalDispatch:
        _preferences = _preferences.copyWith(
          criticalDispatch: !_preferences.criticalDispatch,
        );
      case NotificationPreferenceKey.taskAssigned:
        _preferences =
            _preferences.copyWith(taskAssigned: !_preferences.taskAssigned);
      case NotificationPreferenceKey.taskStatusChanged:
        _preferences = _preferences.copyWith(
          taskStatusChanged: !_preferences.taskStatusChanged,
        );
      case NotificationPreferenceKey.projectUpdates:
        _preferences =
            _preferences.copyWith(projectUpdates: !_preferences.projectUpdates);
      case NotificationPreferenceKey.companyInvitations:
        _preferences = _preferences.copyWith(
          companyInvitations: !_preferences.companyInvitations,
        );
      case NotificationPreferenceKey.upcomingDeadlines:
        _preferences = _preferences.copyWith(
          upcomingDeadlines: !_preferences.upcomingDeadlines,
        );
      case NotificationPreferenceKey.generalAnnouncements:
        _preferences = _preferences.copyWith(
          generalAnnouncements: !_preferences.generalAnnouncements,
        );
      case NotificationPreferenceKey.nightShiftSuppression:
        _preferences = _preferences.copyWith(
          nightShiftSuppression: !_preferences.nightShiftSuppression,
        );
    }
    notifyListeners();
  }
}
