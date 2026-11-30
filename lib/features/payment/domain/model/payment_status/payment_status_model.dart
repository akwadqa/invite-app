import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_status_model.freezed.dart';
part 'payment_status_model.g.dart';

/// Result of one payment, from `invite.api.myfatoorah.get_payment_status`.
@freezed
abstract class PaymentStatusModel with _$PaymentStatusModel {
  const factory PaymentStatusModel({
    @JsonKey(name: 'online_payment') String? onlinePayment,

    /// `true` once the payment succeeded and the messages were added.
    @Default(false) bool paid,
    String? status,
    @JsonKey(name: 'gateway_status') String? gatewayStatus,

    /// MyFatoorah's code when not paid (`MF002` declined, `MF006` cancelled).
    @JsonKey(name: 'error_code') String? errorCode,
    @JsonKey(name: 'messages_added') int? messagesAdded,
    @JsonKey(name: 'messages_left') int? messagesLeft,
  }) = _PaymentStatusModel;

  factory PaymentStatusModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentStatusModelFromJson(json);
}
