import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:invit/features/payment/presentation/controller/checkout_controller.dart';
import 'package:invit/features/payment/presentation/utils/payment_web_args.dart';
import 'package:invit/features/payment/presentation/utils/recharge_format.dart';
import 'package:invit/features/payment/presentation/widgets/checkout_redirect_screen/checkout_redirect_screen_view.dart';
import 'package:invit/src/application/router/app_routes.dart';
import 'package:invit/src/core/shared_widgets/app_screen_header.dart';
import 'package:invit/src/core/utils/functions/async_action_listener.dart';
import 'package:invit/src/infrastructure/api/endpoint/api_endpoints.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// The MyFatoorah checkout web view. The "opening checkout" page stays on top
/// until the checkout has loaded, so the user never sees a blank page. Once
/// the payment is over the page lands on the server's result page; the
/// payment's result is then checked and the success / failed screen opens.
/// Leaving earlier (back) checks whether it was paid anyway: paid opens the
/// success screen, otherwise the user simply goes back.
class PaymentScreen extends ConsumerStatefulWidget {
  const PaymentScreen({super.key, required this.args});

  final PaymentWebArgs args;

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  static const String _readPageText = 'document.body.innerText';

  late final WebViewController _controller;
  bool _hasLoaded = false;

  /// The result page was reached, or the user is leaving; later loads of
  /// the result page are ignored.
  bool _isFinished = false;

  /// The web view is heading to the result page: it still has to load (the
  /// server records the payment there) but its raw JSON is never shown.
  bool _isResultPage = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            _hideIfResultPage(request.url);
            return NavigationDecision.navigate;
          },
          onPageStarted: _hideIfResultPage,
          onUrlChange: (change) => _hideIfResultPage(change.url),
          onPageFinished: _onPageFinished,
        ),
      )
      ..loadRequest(Uri.parse(widget.args.url));
  }

  void _reload() {
    _controller.loadRequest(Uri.parse(widget.args.url));
  }

  /// Leaves this page. `Navigator.pop` is used because the [PopScope] below
  /// only stops the system back gesture, not this call.
  void _back() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) navigator.pop();
  }

  /// Back from the checkout. Before the checkout loaded nothing was paid;
  /// after it, the payment is checked first.
  void _leave() {
    if (_isFinished) return;
    if (!_hasLoaded) {
      _back();
      return;
    }
    _isFinished = true;
    ref
        .read(checkoutControllerProvider.notifier)
        .checkPaymentOnLeave(widget.args.onlinePayment);
  }

  /// Covers the web view as soon as it starts going to the result page.
  void _hideIfResultPage(String? url) {
    if (!mounted || _isResultPage || url == null) return;
    if (!_isResultPageUrl(url)) return;
    setState(() => _isResultPage = true);
  }

  bool _isResultPageUrl(String url) =>
      url.contains(ApiEndPoints.paymentRedirect);

  Future<void> _onPageFinished(String url) async {
    if (!mounted) return;
    _hideIfResultPage(url);
    if (!_hasLoaded) setState(() => _hasLoaded = true);
    if (_isFinished || !_isResultPageUrl(url)) return;
    _isFinished = true;

    String? page;
    try {
      final text = await _controller.runJavaScriptReturningResult(
        _readPageText,
      );
      page = text is String ? text : null;
    } catch (_) {
      page = null;
    }
    if (!mounted) return;
    ref
        .read(checkoutControllerProvider.notifier)
        .checkPaymentResult(
          onlinePayment: widget.args.onlinePayment,
          resultPage: page,
        );
  }

  void _listenLeaveCheck() {
    ref.listen(
      checkoutControllerProvider.select((state) => state.value?.leaveCheck),
      (previous, next) => handleAsyncAction(
        context,
        previous,
        next,
        onSettled: (result) {
          if (result.value ?? false) {
            _showResult(true);
          } else {
            _back();
          }
        },
      ),
    );
  }

  void _showResult(bool isPaid) {
    context.pushReplacement(
      isPaid ? AppRoutes.paymentSuccessScreen : AppRoutes.paymentFailedScreen,
      extra: widget.args.order,
    );
  }

  @override
  Widget build(BuildContext context) {
    _listenLeaveCheck();
    ref.listen(
      checkoutControllerProvider.select((state) => state.value?.paymentResult),
      (previous, next) => handleAsyncAction(
        context,
        previous,
        next,
        onSettled: (result) {
          final isPaid = result.value;
          if (isPaid == null) return;
          _showResult(isPaid);
        },
      ),
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _leave();
      },
      child: Scaffold(
        backgroundColor: AppColors.pageBackground,
        body: Stack(
          children: [
            Column(
              children: [
                AppScreenHeader(
                  title: 'checkout_title'.tr(),
                  subtitle: 'checkout_web_subtitle'.tr(),
                  onBack: _leave,
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: WebViewWidget(controller: _controller),
                      ),
                      if (_isResultPage)
                        const Positioned.fill(
                          child: ColoredBox(color: AppColors.pageBackground),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            if (!_hasLoaded)
              Positioned.fill(
                child: CheckoutRedirectScreenView(
                  amount:
                      '${RechargeFormat.thousands(widget.args.order.plan.price)} ${'qar'.tr()}',
                  onBack: _leave,
                  onRetry: _reload,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
