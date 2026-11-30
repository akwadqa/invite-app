import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invit/features/payment/domain/model/payment_link/payment_link_model.dart';

part 'checkout_state.freezed.dart';

@freezed
abstract class CheckoutState with _$CheckoutState {
  const factory CheckoutState({
    /// The MyFatoorah checkout (page address and payment id); idle
    /// (`AsyncData(null)`) before opening.
    @Default(AsyncData(null)) AsyncValue<PaymentLinkModel?> paymentLink,

    /// Whether the payment went through (`true` paid, `false` declined or
    /// cancelled), checked once the web view lands on the result page. Idle
    /// (`AsyncData(null)`) until then.
    @Default(AsyncData(null)) AsyncValue<bool?> paymentResult,

    /// Whether the payment went through when the user leaves the checkout
    /// before it reached the result page (`true` paid). Idle
    /// (`AsyncData(null)`) until then.
    @Default(AsyncData(null)) AsyncValue<bool?> leaveCheck,
  }) = _CheckoutState;
}
