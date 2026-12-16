import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invit/features/event/domain/model/template%20model/template_model.dart';

/// Reads the event's invitation template, sent by the API either as the full
/// template object or as its name alone. Writing sends the name, which is
/// what creating and updating an event expect.
class InviteTemplateConverter
    implements JsonConverter<TemplateModel?, Object?> {
  const InviteTemplateConverter();

  @override
  TemplateModel? fromJson(Object? json) => switch (json) {
    final String name => TemplateModel(name: name),
    final Map<String, dynamic> template => TemplateModel.fromJson(template),
    _ => null,
  };

  @override
  Object? toJson(TemplateModel? template) => template?.name;
}
