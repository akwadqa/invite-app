import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

/// What a Google Maps link points to: its point, its place name, or both.
class GoogleMapsLinkTarget {
  const GoogleMapsLinkTarget({this.latLng, this.name});

  final LatLng? latLng;
  final String? name;

  bool get isEmpty => latLng == null && (name?.isEmpty ?? true);
}

/// The link has no place or point the app can read, e.g. a saved list or a
/// "My Maps" map.
class UnsupportedGoogleMapsLink implements Exception {
  const UnsupportedGoogleMapsLink();
}

/// Finds and reads Google Maps links pasted in the location search.
///
/// Handles what users copy from Google Maps:
/// - the share link of the apps: `maps.app.goo.gl/…` (and the older
///   `goo.gl/maps/…`), often with the place name before it and `?g_st=…`
///   after it;
/// - the browser address:
///   `google.<tld>/maps/place/<name>/@lat,lng,17z/data=…!3d<lat>!4d<lng>`,
///   `/maps/search/lat,+lng`, `/maps/dir/…/<destination>`,
///   `/maps/@lat,lng,12z`;
/// - `maps.google.com/?q=<lat,lng or name>`, `?query=`, `?ll=`, `?daddr=`.
abstract final class GoogleMapsLink {
  static const String _shortHost = 'maps.app.goo.gl';
  static const String _legacyShortHost = 'goo.gl';
  static const String _mapsSegment = 'maps';
  static const List<String> _queryKeys = [
    'q',
    'query',
    'destination',
    'daddr',
    'll',
    'center',
  ];

  static final RegExp _linkPattern = RegExp(
    r'(?:https?://)?'
    r'(?:maps\.app\.goo\.gl/|goo\.gl/maps/|maps\.google\.[a-z.]+[/?]'
    r'|(?:www\.)?google\.[a-z.]+/maps)'
    r'[^\s<>"]*',
    caseSensitive: false,
  );
  static final RegExp _scheme = RegExp(r'^https?://', caseSensitive: false);
  static final RegExp _trailingPunctuation = RegExp(r'[.,;:)\]]+$');
  static final RegExp _coordinates = RegExp(
    r'^\s*(-?\d{1,3}(?:\.\d+)?)\s*,\s*(-?\d{1,3}(?:\.\d+)?)\s*$',
  );

  /// `!3d<lat>!4d<lng>` in the `data=` part: the exact pin of a place.
  static final RegExp _pin = RegExp(
    r'!3d(-?\d+(?:\.\d+)?)!4d(-?\d+(?:\.\d+)?)',
  );

  /// `@lat,lng,zoom`: the centre of the map when the link was copied.
  static final RegExp _camera = RegExp(r'@(-?\d+(?:\.\d+)?),(-?\d+(?:\.\d+)?)');

  /// Direction marks Google wraps some right-to-left names in.
  static final RegExp _directionMarks = RegExp(r'[\u200e\u200f\u202a-\u202e]');

  /// The first Google Maps link in [text], or `null` when there is none.
  static Uri? find(String text) {
    final match = _linkPattern.firstMatch(text)?[0];
    if (match == null) return null;
    final link = match.replaceFirst(_trailingPunctuation, '');
    return Uri.tryParse(_scheme.hasMatch(link) ? link : 'https://$link');
  }

  /// Whether [link] is a short link that redirects to the full address.
  static bool isShortLink(Uri link) {
    final host = link.host.toLowerCase();
    if (host == _shortHost) return true;
    return host == _legacyShortHost &&
        link.path.toLowerCase().startsWith('/$_mapsSegment');
  }

  /// Reads `lat, lng` typed or pasted on their own.
  static LatLng? coordinatesFrom(String text) {
    final match = _coordinates.firstMatch(text.replaceAll('+', ' '));
    if (match == null) return null;
    return _latLng(match[1], match[2]);
  }

  /// Reads the point and the place name of a full (not short) link.
  static GoogleMapsLinkTarget parse(Uri link) {
    final segments = link.pathSegments
        .where((segment) => segment.isNotEmpty)
        .map(_decode)
        .toList();
    // Old links keep the place data in the fragment: `#!q=…&data=…`.
    final address = _decode('${link.path}#${link.fragment}');
    final mapsIndex = segments.indexOf(_mapsSegment);
    final kind = mapsIndex < 0 ? null : segments.elementAtOrNull(mapsIndex + 1);
    final isDirections = kind == 'dir';

    String? name;
    LatLng? point;

    final value = switch (kind) {
      'place' || 'search' => segments.elementAtOrNull(mapsIndex + 2),
      'dir' => _destinationOf(segments.skip(mapsIndex + 2)),
      _ => null,
    };
    if (value != null && !_isMapPart(value)) {
      point = coordinatesFrom(value);
      if (point == null) name = _cleanName(value);
    }

    // The route's points are not the destination, so directions skip the pin.
    if (!isDirections) point ??= _lastMatch(_pin, address);

    final query = {...link.queryParameters, ..._fragmentQuery(link.fragment)};
    for (final key in _queryKeys) {
      final queryValue = query[key]?.trim();
      if (queryValue == null || queryValue.isEmpty) continue;
      final queryPoint = coordinatesFrom(queryValue);
      if (queryPoint != null) {
        point ??= queryPoint;
      } else {
        name ??= _cleanName(queryValue);
      }
    }

    if (!isDirections) point ??= _lastMatch(_camera, address);

    return GoogleMapsLinkTarget(
      latLng: point,
      name: (name?.isEmpty ?? true) ? null : name,
    );
  }

  /// The last stop of a `/maps/dir/<from>/<to>/@…/data=…` route.
  static String? _destinationOf(Iterable<String> stops) =>
      stops.takeWhile((stop) => !_isMapPart(stop)).lastOrNull;

  /// `@lat,lng,zoom`, `data=…` and `am=t` are map settings, not places.
  static bool _isMapPart(String segment) =>
      segment.startsWith('@') || segment.contains('=');

  /// Google's old links keep the query in the fragment: `#!q=…`.
  static Map<String, String> _fragmentQuery(String fragment) {
    final start = fragment.indexOf('q=');
    if (start < 0) return const {};
    try {
      return Uri.splitQueryString(fragment.substring(start));
    } on FormatException {
      return const {};
    }
  }

  static LatLng? _lastMatch(RegExp pattern, String text) {
    final match = pattern.allMatches(text).lastOrNull;
    return match == null ? null : _latLng(match[1], match[2]);
  }

  static LatLng? _latLng(String? latitude, String? longitude) {
    final lat = double.tryParse(latitude ?? '');
    final lng = double.tryParse(longitude ?? '');
    if (lat == null || lng == null) return null;
    if (lat.abs() > 90 || lng.abs() > 180) return null;
    return LatLng(lat, lng);
  }

  /// In Maps paths `+` stands for a space; a real `+` is sent as `%2B`.
  static String _decode(String text) {
    final spaced = text.replaceAll('+', ' ');
    try {
      return Uri.decodeComponent(spaced);
    } on ArgumentError {
      return spaced;
    }
  }

  static String _cleanName(String name) =>
      name.replaceAll(_directionMarks, '').trim();
}
