// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_link_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentLinkModel _$PaymentLinkModelFromJson(Map<String, dynamic> json) =>
    _PaymentLinkModel(
      paymentUrl: json['payment_url'] as String?,
      onlinePayment: json['online_payment'] as String?,
    );

Map<String, dynamic> _$PaymentLinkModelToJson(_PaymentLinkModel instance) =>
    <String, dynamic>{
      'payment_url': instance.paymentUrl,
      'online_payment': instance.onlinePayment,
    };
