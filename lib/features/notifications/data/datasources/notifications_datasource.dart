import 'package:invit/features/notifications/domain/model/app_notifications_model.dart';
import 'package:invit/src/infrastructure/api/endpoint/api_endpoints.dart';
import 'package:invit/src/infrastructure/api/response/api_response.dart';
import 'package:invit/src/infrastructure/network/services/network_service.dart';

class NotificationsDatasource {
  final NetworkService _networkService;

  NotificationsDatasource(this._networkService);

  /// One page of the user's notifications, newest first.
  Future<ApiResponse<List<AppNotificationsModel>>> getNotifications({
    required int page,
    required int limit,
  }) async {
    try {
      final response = await _networkService.get(
        ApiEndPoints.appNotification,
        queryParameters: {'page_no': page, 'limit': limit},
      );
      return ApiResponse.fromJson(
        response.data,
        (json) => [
          if (json is List)
            for (final item in json)
              if (item is Map<String, dynamic>)
                AppNotificationsModel.fromJson(item),
        ],
      );
    } catch (e) {
      return ApiResponse.error(message: e.toString());
    }
  }
}
