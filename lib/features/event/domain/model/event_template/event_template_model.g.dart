// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_template_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventTemplateModel _$EventTemplateModelFromJson(Map<String, dynamic> json) =>
    _EventTemplateModel(
      name: json['name'] as String?,
      templateName: json['template_name'] as String?,
      occasionType: json['occasion_type'] as String?,
      headerType: json['header_type'] as String?,
      footer: json['footer'] as String?,
      message: json['message'] as String?,
      image: json['image'] as String?,
      buttons:
          (json['buttons'] as List<dynamic>?)
              ?.map(
                (e) => EventTemplateButtonModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const <EventTemplateButtonModel>[],
    );

Map<String, dynamic> _$EventTemplateModelToJson(_EventTemplateModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'template_name': instance.templateName,
      'occasion_type': instance.occasionType,
      'header_type': instance.headerType,
      'footer': instance.footer,
      'message': instance.message,
      'image': instance.image,
      'buttons': instance.buttons,
    };

_EventTemplateButtonModel _$EventTemplateButtonModelFromJson(
  Map<String, dynamic> json,
) => _EventTemplateButtonModel(
  buttonType: json['button_type'] as String?,
  buttonLabel: json['button_label'] as String?,
  actionType: json['action_type'] as String?,
  phoneNumber: json['phone_number'] as String?,
  websiteUrl: json['website_url'] as String?,
  flow: json['flow'] as String?,
  linkedTemplate: json['linked_template'] == null
      ? null
      : EventTemplateModel.fromJson(
          json['linked_template'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$EventTemplateButtonModelToJson(
  _EventTemplateButtonModel instance,
) => <String, dynamic>{
  'button_type': instance.buttonType,
  'button_label': instance.buttonLabel,
  'action_type': instance.actionType,
  'phone_number': instance.phoneNumber,
  'website_url': instance.websiteUrl,
  'flow': instance.flow,
  'linked_template': instance.linkedTemplate,
};
