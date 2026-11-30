import 'package:invit/features/payment/presentation/utils/payment_order.dart';

/// What the checkout web view needs: where to go, the payment to check once
/// it is over, and the order being paid (for the "opening checkout" page it
/// shows while loading).
class PaymentWebArgs {
  const PaymentWebArgs({
    required this.url,
    required this.onlinePayment,
    required this.order,
  });

  final String url;

  /// MyFatoorah payment id (`online_payment`) used to read the result.
  final String onlinePayment;
  final PaymentOrder order;
}
