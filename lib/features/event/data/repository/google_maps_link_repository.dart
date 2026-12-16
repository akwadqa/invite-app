import 'package:invit/features/event/data/data_source/google_maps_link_data_source.dart';
import 'package:invit/features/event/domain/model/google_maps_link/google_maps_link.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'google_maps_link_repository.g.dart';

@Riverpod(keepAlive: true)
GoogleMapsLinkRepository googleMapsLinkRepository(Ref ref) =>
    GoogleMapsLinkRepository(GoogleMapsLinkDataSource());

class GoogleMapsLinkRepository {
  GoogleMapsLinkRepository(this._dataSource);

  final GoogleMapsLinkDataSource _dataSource;

  /// Reads the point and place name [link] points to, expanding it first
  /// when it is a short link. Throws [UnsupportedGoogleMapsLink] when the
  /// link has neither.
  Future<GoogleMapsLinkTarget> read(Uri link) async {
    final fullLink = await _dataSource.expand(link);
    final target = GoogleMapsLink.parse(fullLink);
    if (target.isEmpty) throw const UnsupportedGoogleMapsLink();
    return target;
  }
}
