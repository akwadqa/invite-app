import 'package:invit/features/payment/domain/model/balance/balance_model.dart';
import 'package:invit/features/payment/domain/model/payment_link/payment_link_model.dart';
import 'package:invit/features/payment/domain/model/payment_status/payment_status_model.dart';
import 'package:invit/src/infrastructure/api/endpoint/api_endpoints.dart';
import 'package:invit/src/infrastructure/api/response/api_response.dart';
import 'package:invit/src/infrastructure/network/services/network_service.dart';
import 'package:invit/src/logger/log_services/dev_logger.dart';

class PaymentRemoteDataSource {
  final NetworkService _networkService;

  PaymentRemoteDataSource(this._networkService);

  /// Creates a MyFatoorah checkout for [bundle] (the bundle name), in
  /// [language] (`ar` / `en`).
  Future<ApiResponse<PaymentLinkModel>> getPaymentLink(
    String bundle,
    String language,
  ) async {
    try {
      final response = await _networkService.get(
        ApiEndPoints.getPaymentLink,
        queryParameters: {'bundle': bundle, 'language': language},
      );

      return ApiResponse.fromJson(
        response.data,
        (json) => PaymentLinkModel.fromJson(json as Map<String, dynamic>),
      );
    } catch (e) {
      return ApiResponse.error(message: e.toString());
    }
  }

  /// The result of the payment [onlinePayment] (from [getPaymentLink]).
  Future<ApiResponse<PaymentStatusModel>> getPaymentStatus(
    String onlinePayment,
  ) async {
    try {
      final response = await _networkService.get(
        ApiEndPoints.getPaymentStatus,
        queryParameters: {'online_payment': onlinePayment},
      );

      return ApiResponse.fromJson(
        response.data,
        (json) => PaymentStatusModel.fromJson(json as Map<String, dynamic>),
      );
    } catch (e) {
      return ApiResponse.error(message: e.toString());
    }
  }

  Future<ApiResponse<BalanceModel>> getBalance({required int page}) async {
    try {
      final response = await _networkService.get(
        ApiEndPoints.getBalance,
        data: {'page_no': page, 'limit': 10},
      );

      if (response.data == null || response.statusCode != 200) {
        throw Exception('Failed to load data');
      }

      return ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
        (json) => BalanceModel.fromJson(json as Map<String, dynamic>),
      );
    } catch (e) {
      Dev.logLine('Error in getBalance: $e');
      rethrow;
    }
  }
}
