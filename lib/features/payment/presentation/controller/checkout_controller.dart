import 'dart:convert';

import 'package:invit/features/payment/data/repository/payment_repository.dart';
import 'package:invit/features/payment/domain/model/payment_link/payment_link_model.dart';
import 'package:invit/features/payment/presentation/controller/checkout_state.dart';
import 'package:invit/features/payment/presentation/utils/payment_constants.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'checkout_controller.g.dart';

/// Opens a MyFatoorah checkout for a plan and reads its result. The "opening
/// checkout" screen is the loading UI of [openCheckout], so no loading dialog
/// is shown on top of it.
@riverpod
class CheckoutController extends _$CheckoutController {
  static const String _successMessage = 'Txn Success';
  static const int _noError = 0;

  int _latestOpenRequest = 0;

  CheckoutState get _current => state.requireValue;
  void _emit(CheckoutState newState) => state = AsyncData(newState);

  @override
  FutureOr<CheckoutState> build() => const CheckoutState();

  /// Creates the checkout of [planId] (the bundle name) in [language]
  /// (`ar` / `en`) and keeps the state loading for at least
  /// [PaymentConstants.redirectDuration]. Returns the checkout, or `null`
  /// when it failed or became outdated.
  Future<PaymentLinkModel?> openCheckout(
    String planId, {
    required String language,
  }) async {
    final requestId = ++_latestOpenRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestOpenRequest;
    final repository = ref.read(paymentRepositoryProvider);
    final minimumWait = Future<void>.delayed(PaymentConstants.redirectDuration);

    _emit(_current.copyWith(paymentLink: const AsyncLoading()));
    try {
      final response = await repository.getPaymentUrl(planId, language);
      await minimumWait;
      if (isOutdated()) return null;
      final link = response.data;
      final url = link?.paymentUrl ?? '';
      if (response.hasFailed || link == null || url.isEmpty) {
        _emit(
          _current.copyWith(
            paymentLink: AsyncError(response.message ?? '', StackTrace.current),
          ),
        );
        return null;
      }
      _emit(_current.copyWith(paymentLink: AsyncData(link)));
      return link;
    } catch (error, stackTrace) {
      await minimumWait;
      if (isOutdated()) return null;
      _emit(_current.copyWith(paymentLink: AsyncError(error, stackTrace)));
      return null;
    }
  }

  /// Called once the web view has loaded the result page. Asks the server
  /// whether [onlinePayment] was paid; if that request fails, falls back to
  /// what the result page itself says ([resultPage], its JSON text).
  Future<void> checkPaymentResult({
    required String onlinePayment,
    required String? resultPage,
  }) async {
    if (_current.paymentResult.isLoading) return;
    final repository = ref.read(paymentRepositoryProvider);
    _emit(_current.copyWith(paymentResult: const AsyncLoading()));

    final fromPage = _isPaidPage(resultPage);
    if (onlinePayment.isEmpty) {
      _emit(_current.copyWith(paymentResult: AsyncData(fromPage ?? false)));
      return;
    }
    try {
      final response = await repository.getPaymentStatus(onlinePayment);
      if (!ref.mounted) return;
      final status = response.data;
      // A declined / cancelled payment is a failed response (`error: 1`).
      final isPaid = !response.hasFailed && (status?.paid ?? false);
      final reachedServer = response.status != null || response.hasFailed;
      _emit(
        _current.copyWith(
          paymentResult: AsyncData(
            reachedServer ? isPaid : (fromPage ?? false),
          ),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      _emit(_current.copyWith(paymentResult: AsyncData(fromPage ?? false)));
    }
  }

  /// The user leaves the checkout before the result page: asks the server
  /// whether [onlinePayment] was paid anyway. Anything but a confirmed
  /// payment (including a failed request) counts as not paid.
  Future<void> checkPaymentOnLeave(String onlinePayment) async {
    if (_current.leaveCheck.isLoading) return;
    if (onlinePayment.isEmpty) {
      _emit(_current.copyWith(leaveCheck: const AsyncData(false)));
      return;
    }
    final repository = ref.read(paymentRepositoryProvider);
    _emit(_current.copyWith(leaveCheck: const AsyncLoading()));
    try {
      final response = await repository.getPaymentStatus(onlinePayment);
      if (!ref.mounted) return;
      final isPaid = !response.hasFailed && (response.data?.paid ?? false);
      _emit(_current.copyWith(leaveCheck: AsyncData(isPaid)));
    } catch (_) {
      if (!ref.mounted) return;
      _emit(_current.copyWith(leaveCheck: const AsyncData(false)));
    }
  }

  /// `true` / `false` from the result page's JSON
  /// (`{"error": 0, "message": "Txn Success", …}`); `null` when unreadable.
  bool? _isPaidPage(String? page) {
    if (page == null || page.isEmpty) return null;
    try {
      // The web view returns the text as a JSON string literal on Android.
      final decoded = jsonDecode(page);
      final body = decoded is String ? jsonDecode(decoded) : decoded;
      if (body is! Map) return null;
      return body['error'] == _noError && body['message'] == _successMessage;
    } catch (_) {
      return null;
    }
  }
}
