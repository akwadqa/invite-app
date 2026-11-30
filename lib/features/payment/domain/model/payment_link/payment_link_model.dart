import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_link_model.freezed.dart';
part 'payment_link_model.g.dart';

/// A MyFatoorah checkout created by `invite.api.payment.get_payment_url`.
@freezed
abstract class PaymentLinkModel with _$PaymentLinkModel {
  const factory PaymentLinkModel({
    /// The checkout page opened in the web view.
    @JsonKey(name: 'payment_url') String? paymentUrl,

    /// Id of this payment, used to ask for its result.
    @JsonKey(name: 'online_payment') String? onlinePayment,
  }) = _PaymentLinkModel;

  factory PaymentLinkModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentLinkModelFromJson(json);
}
