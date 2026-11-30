// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentStatusModel _$PaymentStatusModelFromJson(Map<String, dynamic> json) =>
    _PaymentStatusModel(
      onlinePayment: json['online_payment'] as String?,
      paid: json['paid'] as bool? ?? false,
      status: json['status'] as String?,
      gatewayStatus: json['gateway_status'] as String?,
      errorCode: json['error_code'] as String?,
      messagesAdded: (json['messages_added'] as num?)?.toInt(),
      messagesLeft: (json['messages_left'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PaymentStatusModelToJson(_PaymentStatusModel instance) =>
    <String, dynamic>{
      'online_payment': instance.onlinePayment,
      'paid': instance.paid,
      'status': instance.status,
      'gateway_status': instance.gatewayStatus,
      'error_code': instance.errorCode,
      'messages_added': instance.messagesAdded,
      'messages_left': instance.messagesLeft,
    };
