import 'package:invit/features/notifications/data/repositories/app_notifications_repository.dart';
import 'package:invit/features/notifications/domain/model/app_notifications_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_notifications_controller.g.dart';

/// The user's notifications, newest first, loaded page by page.
@riverpod
class AppNotificationsController extends _$AppNotificationsController {
  static const int _firstPage = 1;
  static const int _pageSize = 10;

  int _currentPage = _firstPage;
  int _totalPages = _firstPage;
  int _latestRequest = 0;

  @override
  Future<List<AppNotificationsModel>> build() {
    final requestId = ++_latestRequest;
    return _fetch(_firstPage, requestId);
  }

  /// Pull to refresh: reloads the first page, keeping the list meanwhile.
  Future<bool> refresh() async {
    final requestId = ++_latestRequest;
    try {
      final items = await _fetch(_firstPage, requestId);
      if (!ref.mounted || requestId != _latestRequest) return false;
      state = AsyncData(items);
      return true;
    } catch (error, stackTrace) {
      if (!ref.mounted || requestId != _latestRequest) return false;
      if (!state.hasValue) state = AsyncError(error, stackTrace);
      return false;
    }
  }

  /// Reloads after an error, showing the loading skeleton.
  Future<void> retry() async {
    state = const AsyncLoading();
    await refresh();
  }

  /// Appends the next page. Returns whether more pages remain, for the
  /// pagination footer.
  Future<bool> loadNextPage() async {
    final current = state.value;
    if (current == null || _currentPage >= _totalPages) return false;
    final requestId = ++_latestRequest;
    try {
      final items = await _fetch(_currentPage + 1, requestId);
      if (!ref.mounted || requestId != _latestRequest) return false;
      state = AsyncData([...current, ...items]);
      return _currentPage < _totalPages;
    } catch (_) {
      return false;
    }
  }

  /// Loads [page] and, if it is still the latest request, remembers where
  /// the pagination is.
  Future<List<AppNotificationsModel>> _fetch(int page, int requestId) async {
    final repository = ref.read(appNotificationsRepositoryProvider);
    final response = await repository.getNotifications(
      page: page,
      limit: _pageSize,
    );
    if (ref.mounted && requestId == _latestRequest) {
      _currentPage = response.pagination?.currentPage ?? page;
      _totalPages = response.pagination?.totalPages ?? page;
    }
    return response.data ?? const [];
  }
}
