import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/models/app_notification.dart';

abstract class NotificationRepository {
  List<AppNotification> all();
  void markRead(String id);
  void markAllRead();
  void remove(String id);
}

class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl._internal() {
    final now = DateTime.now();
    final read = PrefsStore().getStringList(_readKey).toSet();
    final removed = PrefsStore().getStringList(_removedKey).toSet();
    final seed = [
      AppNotification(
        id: 'n1',
        type: NotificationType.system,
        title: 'Welcome to Rahhal',
        body: 'Explore Jordan, build a trip and collect passport stamps along the way.',
        time: now.subtract(const Duration(minutes: 5)),
      ),
      AppNotification(
        id: 'n2',
        type: NotificationType.tip,
        title: 'Start early at Petra',
        body: 'The Siq is quiet and cool in the first hour after opening.',
        time: now.subtract(const Duration(hours: 3)),
      ),
      AppNotification(
        id: 'n3',
        type: NotificationType.trip,
        title: 'Plan your first trip',
        body: 'Add a few destinations to build your itinerary and budget.',
        time: now.subtract(const Duration(hours: 22)),
      ),
      AppNotification(
        id: 'n4',
        type: NotificationType.offer,
        title: 'Try the travel-style quiz',
        body: 'Answer five quick questions and find your best match in Jordan.',
        time: now.subtract(const Duration(days: 2)),
        read: true,
      ),
    ];
    for (final n in seed) {
      if (removed.contains(n.id)) continue;
      if (read.contains(n.id)) n.read = true;
      _items.add(n);
    }
  }
  static final NotificationRepositoryImpl _instance =
      NotificationRepositoryImpl._internal();
  factory NotificationRepositoryImpl() => _instance;

  static const _readKey = 'notifications.read.v1';
  static const _removedKey = 'notifications.removed.v1';

  final List<AppNotification> _items = [];

  void _persistRead() => PrefsStore().setStringList(
        _readKey,
        [for (final n in _items) if (n.read) n.id],
      );

  @override
  List<AppNotification> all() => List.unmodifiable(_items);

  @override
  void markRead(String id) {
    for (final n in _items) {
      if (n.id == id) n.read = true;
    }
    _persistRead();
  }

  @override
  void markAllRead() {
    for (final n in _items) {
      n.read = true;
    }
    _persistRead();
  }

  @override
  void remove(String id) {
    _items.removeWhere((n) => n.id == id);
    final removed = PrefsStore().getStringList(_removedKey);
    if (!removed.contains(id)) {
      PrefsStore().setStringList(_removedKey, [...removed, id]);
    }
  }
}
