library notification_center;

export "notification_centre_keys.dart";

@Deprecated("NotificationCenter will be Deprecated, Please use callbacks")
class NotificationCenter {
  final _observers = <String, List<Function>>{};
  final _cache = <String, dynamic>{};

  static final NotificationCenter _instance = NotificationCenter.internal();

  factory NotificationCenter() => _instance;

  NotificationCenter.internal();

  void subscribe(String notificationId, Function callback, {dynamic data}) {
    if (!_observers.containsKey(notificationId)) {
      _observers[notificationId] = [];
    }
    if (_cache.containsKey(notificationId)) {
      if (data != null) {
        callback(data);
      } else {
        callback(_cache[notificationId]);
      }
    }
    _observers[notificationId]?.add(callback);
  }

  void unsubscribe(String notificationId, {Function? callback}) {
    if (callback != null) {
      if (_observers.containsKey(notificationId)) {
        _observers[notificationId]!.remove(callback);
      }
    } else {
      _observers.remove(notificationId);
    }
  }

  bool isNotifiedBefore(String notificationId) {
    return _observers.containsKey(notificationId);
  }

  void removeFromCacheAndUnsubscribe(String notificationId,
      {Function? callback}) {
    if (callback != null) {
      if (_observers.containsKey(notificationId)) {
        _observers[notificationId]!.remove(callback);
      }
    } else {
      _observers.remove(notificationId);
      _cache.remove(notificationId);
    }
  }

  void notify(String notificationId, {dynamic data}) {
    if (_observers.containsKey(notificationId)) {
      final observer = _observers[notificationId]!;
      if (data != null) {
        _cache[notificationId] = data;
        for (var callback in observer) {
          callback(data);
        }
      } else {
        for (var callback in observer) {
          callback();
        }
      }
    } else {
      _cache[notificationId] = data;
    }
  }
}
