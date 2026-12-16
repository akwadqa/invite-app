// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_maps_link_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(googleMapsLinkRepository)
final googleMapsLinkRepositoryProvider = GoogleMapsLinkRepositoryProvider._();

final class GoogleMapsLinkRepositoryProvider
    extends
        $FunctionalProvider<
          GoogleMapsLinkRepository,
          GoogleMapsLinkRepository,
          GoogleMapsLinkRepository
        >
    with $Provider<GoogleMapsLinkRepository> {
  GoogleMapsLinkRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'googleMapsLinkRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$googleMapsLinkRepositoryHash();

  @$internal
  @override
  $ProviderElement<GoogleMapsLinkRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GoogleMapsLinkRepository create(Ref ref) {
    return googleMapsLinkRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoogleMapsLinkRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoogleMapsLinkRepository>(value),
    );
  }
}

String _$googleMapsLinkRepositoryHash() =>
    r'fdbd0701b710e74782200078c1604a825c54b18c';
