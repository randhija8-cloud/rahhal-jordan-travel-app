import 'package:flutter/foundation.dart';
import 'package:rahhal/models/app_notification.dart';
import 'package:rahhal/repositories/notification_repository.dart';

class NotificationsController extends ChangeNotifier {
  NotificationsController(this._repository);

  final NotificationRepository _repository;

  List<AppNotification> get items => _repository.all();
  int get unread => items.where((n) => !n.read).length;

  void markRead(String id) {
    _repository.markRead(id);
    notifyListeners();
  }

  void markAllRead() {
    _repository.markAllRead();
    notifyListeners();
  }

  void remove(String id) {
    _repository.remove(id);
    notifyListeners();
  }
}
