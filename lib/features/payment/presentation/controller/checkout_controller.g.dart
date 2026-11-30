// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Opens a MyFatoorah checkout for a plan and reads its result. The "opening
/// checkout" screen is the loading UI of [openCheckout], so no loading dialog
/// is shown on top of it.

@ProviderFor(CheckoutController)
final checkoutControllerProvider = CheckoutControllerProvider._();

/// Opens a MyFatoorah checkout for a plan and reads its result. The "opening
/// checkout" screen is the loading UI of [openCheckout], so no loading dialog
/// is shown on top of it.
final class CheckoutControllerProvider
    extends $AsyncNotifierProvider<CheckoutController, CheckoutState> {
  /// Opens a MyFatoorah checkout for a plan and reads its result. The "opening
  /// checkout" screen is the loading UI of [openCheckout], so no loading dialog
  /// is shown on top of it.
  CheckoutControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'checkoutControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$checkoutControllerHash();

  @$internal
  @override
  CheckoutController create() => CheckoutController();
}

String _$checkoutControllerHash() =>
    r'6e6f4464bceb93f8b8f1ad6bda63383719c6f30d';

/// Opens a MyFatoorah checkout for a plan and reads its result. The "opening
/// checkout" screen is the loading UI of [openCheckout], so no loading dialog
/// is shown on top of it.

abstract class _$CheckoutController extends $AsyncNotifier<CheckoutState> {
  FutureOr<CheckoutState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CheckoutState>, CheckoutState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CheckoutState>, CheckoutState>,
              AsyncValue<CheckoutState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
