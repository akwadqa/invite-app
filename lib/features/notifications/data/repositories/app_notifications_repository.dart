import 'package:invit/features/notifications/data/datasources/notifications_datasource.dart';
import 'package:invit/features/notifications/domain/model/app_notifications_model.dart';
import 'package:invit/src/infrastructure/api/response/api_response.dart';
import 'package:invit/src/infrastructure/network/exception/dio_exceptions.dart';
import 'package:invit/src/infrastructure/network/services/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_notifications_repository.g.dart';

@Riverpod(keepAlive: true)
AppNotificationsRepository appNotificationsRepository(Ref ref) {
  final networkService = ref.watch(networkServiceProvider());
  return AppNotificationsRepository(NotificationsDatasource(networkService));
}

class AppNotificationsRepository {
  final NotificationsDatasource _remoteDataSource;

  AppNotificationsRepository(this._remoteDataSource);

  /// Throws [AppException] when the request fails.
  Future<ApiResponse<List<AppNotificationsModel>>> getNotifications({
    required int page,
    required int limit,
  }) async {
    final result = await _remoteDataSource.getNotifications(
      page: page,
      limit: limit,
    );
    if (result.hasFailed) throw AppException(result.message);
    return result;
  }
}
