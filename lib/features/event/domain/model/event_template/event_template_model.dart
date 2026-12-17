import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_template_model.freezed.dart';
part 'event_template_model.g.dart';

/// A WhatsApp template as returned by the event details API
/// (`invite_template`, `confirmed_template`, `declined_template`).
@freezed
abstract class EventTemplateModel with _$EventTemplateModel {
  const factory EventTemplateModel({
    String? name,
    @JsonKey(name: 'template_name') String? templateName,
    @JsonKey(name: 'occasion_type') String? occasionType,
    @JsonKey(name: 'header_type') String? headerType,
    String? footer,
    String? message,
    String? image,
    @Default(<EventTemplateButtonModel>[])
    List<EventTemplateButtonModel> buttons,
  }) = _EventTemplateModel;

  factory EventTemplateModel.fromJson(Map<String, dynamic> json) =>
      _$EventTemplateModelFromJson(json);
}

@freezed
abstract class EventTemplateButtonModel with _$EventTemplateButtonModel {
  const factory EventTemplateButtonModel({
    @JsonKey(name: 'button_type') String? buttonType,
    @JsonKey(name: 'button_label') String? buttonLabel,
    @JsonKey(name: 'action_type') String? actionType,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(name: 'website_url') String? websiteUrl,
    String? flow,
    @JsonKey(name: 'linked_template') EventTemplateModel? linkedTemplate,
  }) = _EventTemplateButtonModel;

  factory EventTemplateButtonModel.fromJson(Map<String, dynamic> json) =>
      _$EventTemplateButtonModelFromJson(json);
}
