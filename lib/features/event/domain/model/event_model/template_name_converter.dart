import 'package:freezed_annotation/freezed_annotation.dart';

/// Reads a template field as its `name`.
///
/// The API sends a template either as its name or as an object holding
/// `name`; both are read as the name. Writing sends the name back.
class TemplateNameConverter implements JsonConverter<String?, Object?> {
  const TemplateNameConverter();

  @override
  String? fromJson(Object? json) => switch (json) {
    final String name => name,
    {'name': final String name} => name,
    _ => null,
  };

  @override
  Object? toJson(String? name) => name;
}
