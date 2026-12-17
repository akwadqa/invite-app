// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_notifications_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The user's notifications, newest first, loaded page by page.

@ProviderFor(AppNotificationsController)
final appNotificationsControllerProvider =
    AppNotificationsControllerProvider._();

/// The user's notifications, newest first, loaded page by page.
final class AppNotificationsControllerProvider
    extends
        $AsyncNotifierProvider<
          AppNotificationsController,
          List<AppNotificationsModel>
        > {
  /// The user's notifications, newest first, loaded page by page.
  AppNotificationsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appNotificationsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appNotificationsControllerHash();

  @$internal
  @override
  AppNotificationsController create() => AppNotificationsController();
}

String _$appNotificationsControllerHash() =>
    r'fd4d4b0e0ca13eb49a08756b2ba637d8a25b77e9';

/// The user's notifications, newest first, loaded page by page.

abstract class _$AppNotificationsController
    extends $AsyncNotifier<List<AppNotificationsModel>> {
  FutureOr<List<AppNotificationsModel>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<AppNotificationsModel>>,
              List<AppNotificationsModel>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<AppNotificationsModel>>,
                List<AppNotificationsModel>
              >,
              AsyncValue<List<AppNotificationsModel>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
