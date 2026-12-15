// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Home feed: the user's events (paginated), balance, bundles and occasion
/// types. Other screens read the balance, bundles and types from it.
///
/// Kept alive for the whole signed-in session through a keep-alive link.
/// [endSession] releases it on logout so the provider is disposed with its
/// data: the next account starts from a clean loading state instead of
/// showing the previous account's events while its own load.

@ProviderFor(HomeController)
final homeControllerProvider = HomeControllerProvider._();

/// Home feed: the user's events (paginated), balance, bundles and occasion
/// types. Other screens read the balance, bundles and types from it.
///
/// Kept alive for the whole signed-in session through a keep-alive link.
/// [endSession] releases it on logout so the provider is disposed with its
/// data: the next account starts from a clean loading state instead of
/// showing the previous account's events while its own load.
final class HomeControllerProvider
    extends $AsyncNotifierProvider<HomeController, HomeModel> {
  /// Home feed: the user's events (paginated), balance, bundles and occasion
  /// types. Other screens read the balance, bundles and types from it.
  ///
  /// Kept alive for the whole signed-in session through a keep-alive link.
  /// [endSession] releases it on logout so the provider is disposed with its
  /// data: the next account starts from a clean loading state instead of
  /// showing the previous account's events while its own load.
  HomeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeControllerHash();

  @$internal
  @override
  HomeController create() => HomeController();
}

String _$homeControllerHash() => r'f389435d5dbd411693e9c2a20efff4b881964d65';

/// Home feed: the user's events (paginated), balance, bundles and occasion
/// types. Other screens read the balance, bundles and types from it.
///
/// Kept alive for the whole signed-in session through a keep-alive link.
/// [endSession] releases it on logout so the provider is disposed with its
/// data: the next account starts from a clean loading state instead of
/// showing the previous account's events while its own load.

abstract class _$HomeController extends $AsyncNotifier<HomeModel> {
  FutureOr<HomeModel> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<HomeModel>, HomeModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<HomeModel>, HomeModel>,
              AsyncValue<HomeModel>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(homeEventSections)
final homeEventSectionsProvider = HomeEventSectionsProvider._();

final class HomeEventSectionsProvider
    extends
        $FunctionalProvider<
          HomeEventSections,
          HomeEventSections,
          HomeEventSections
        >
    with $Provider<HomeEventSections> {
  HomeEventSectionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeEventSectionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeEventSectionsHash();

  @$internal
  @override
  $ProviderElement<HomeEventSections> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HomeEventSections create(Ref ref) {
    return homeEventSections(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeEventSections value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeEventSections>(value),
    );
  }
}

String _$homeEventSectionsHash() => r'97ac71bbdfc13106b96e20fa8efcf6de72534160';
