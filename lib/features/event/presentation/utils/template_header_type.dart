/// The WhatsApp template header sent by the backend as `header_type`.
enum TemplateHeaderType {
  image('image'),
  text('text'),
  none('none');

  const TemplateHeaderType(this.apiValue);

  final String apiValue;

  static TemplateHeaderType? fromApi(String? value) {
    final normalized = value?.trim().toLowerCase();
    return values.where((type) => type.apiValue == normalized).firstOrNull;
  }

  /// `false` only when the backend says the header is not an image; an
  /// unknown or missing `header_type` falls back to the image it sends.
  static bool allowsImage(String? value) {
    final type = fromApi(value);
    return type == null || type == image;
  }

  /// `true` when the header is an image even if the template has no image of
  /// its own: WhatsApp then sends the event's image.
  static bool usesEventImage(String? value) => fromApi(value) == image;
}
