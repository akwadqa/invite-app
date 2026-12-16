import 'package:dio/dio.dart';
import 'package:invit/features/event/domain/model/google_maps_link/google_maps_link.dart';

/// Expands Google Maps short links (`maps.app.goo.gl/…`) to their full
/// address by reading the redirects, without loading the Maps page.
///
/// Uses its own [Dio]: the app's client adds the user's token to every
/// request and signs the user out on a 401, neither of which may reach Google.
class GoogleMapsLinkDataSource {
  GoogleMapsLinkDataSource([Dio? dio])
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: _timeout,
              receiveTimeout: _timeout,
              followRedirects: false,
              validateStatus: (status) => status != null && status < 400,
              // A browser user agent on Android is answered with an
              // `intent://` redirect to the Maps app instead of the address.
              headers: const {'User-Agent': _userAgent},
            ),
          );

  final Dio _dio;

  static const Duration _timeout = Duration(seconds: 15);
  static const String _userAgent = 'Dart/3 (dart:io)';
  static const String _locationHeader = 'location';
  static const String _consentHostPrefix = 'consent.';
  static const String _consentTarget = 'continue';
  static const int _maxRedirects = 5;

  /// The full address [link] redirects to; [link] itself when it is not a
  /// short link. Throws [UnsupportedGoogleMapsLink] when it leads nowhere.
  Future<Uri> expand(Uri link) async {
    var current = link;
    for (var hop = 0; hop < _maxRedirects; hop++) {
      if (!GoogleMapsLink.isShortLink(current)) return current;
      final response = await _dio.headUri<void>(current);
      final location = response.headers.value(_locationHeader);
      if (location == null) throw const UnsupportedGoogleMapsLink();
      current = _skipConsent(current.resolve(location));
    }
    if (GoogleMapsLink.isShortLink(current)) {
      throw const UnsupportedGoogleMapsLink();
    }
    return current;
  }

  /// In some regions Google first asks for cookie consent and passes the
  /// real address in `continue`.
  Uri _skipConsent(Uri link) {
    if (!link.host.startsWith(_consentHostPrefix)) return link;
    final target = link.queryParameters[_consentTarget];
    return Uri.tryParse(target ?? '') ?? link;
  }
}
