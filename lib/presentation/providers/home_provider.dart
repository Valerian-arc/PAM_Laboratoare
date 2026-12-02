import 'package:flutter/foundation.dart';

import '../../core/error/failures.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/usecases/get_home_feed.dart';
import 'load_status.dart';

/// State of the Home page. Gets its data only through the [GetHomeFeed]
/// use case; it does not know about HTTP or JSON.
class HomeProvider extends ChangeNotifier {
  final GetHomeFeed _getHomeFeed;

  HomeProvider(this._getHomeFeed);

  LoadStatus _status = LoadStatus.initial;
  HomeFeed? _data;
  String? _error;

  LoadStatus get status => _status;
  HomeFeed? get data => _data;
  String? get error => _error;
  bool get hasUnreadNotifications =>
      _data?.header.notification.hasUnread ?? false;

  /// Loads the page. With [refresh] the current content stays visible while
  /// new data is fetched (pull-to-refresh), otherwise a loader is shown.
  Future<void> load({bool refresh = false}) async {
    if (_status == LoadStatus.loading) return;
    _status = LoadStatus.loading;
    _error = null;
    if (!refresh) _data = null;
    notifyListeners();

    try {
      _data = await _getHomeFeed();
      _status = LoadStatus.success;
    } on Failure catch (f) {
      _error = f.message;
      _status = _data == null ? LoadStatus.failure : LoadStatus.success;
    }
    notifyListeners();
  }

  void markNotificationsRead() {
    final data = _data;
    if (data == null || !data.header.notification.hasUnread) return;
    _data = data.copyWith(
      header: data.header.copyWith(
        notification: data.header.notification.copyWith(hasUnread: false),
      ),
    );
    notifyListeners();
  }
}
