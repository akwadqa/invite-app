import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:invit/features/event/presentation/utils/create_event_flow_constants.dart';
import 'package:invit/features/event/presentation/utils/create_event_sending_args.dart';
import 'package:invit/features/event/presentation/widgets/create_event_sending_screen/create_event_sending_screen_countdown.dart';
import 'package:invit/features/event/presentation/widgets/create_event_sending_screen/create_event_sending_screen_message.dart';
import 'package:invit/features/payment/presentation/widgets/checkout_redirect_screen/checkout_redirect_screen_hero.dart';
import 'package:invit/gen/assets.gen.dart';
import 'package:invit/src/application/router/app_routes.dart';
import 'package:invit/src/core/shared_widgets/app_toast.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:invit/src/resourses/font_manager/app_text_style.dart';

/// Shown after the invitations are sent: waits a few seconds so WhatsApp can
/// deliver them, then opens the event. Back (or "Open event now") skips the
/// wait.
class CreateEventSendingScreen extends StatefulWidget {
  const CreateEventSendingScreen({super.key, required this.args});

  final CreateEventSendingArgs args;

  @override
  State<CreateEventSendingScreen> createState() =>
      _CreateEventSendingScreenState();
}

class _CreateEventSendingScreenState extends State<CreateEventSendingScreen> {
  static const int _totalSeconds = CreateEventFlowConstants.sendingWaitSeconds;
  static const Duration _tick = Duration(seconds: 1);
  static const double _iconSize = 18;
  static const EdgeInsets _messagePadding = EdgeInsets.fromLTRB(28, 32, 28, 0);
  static const EdgeInsets _bottomPadding = EdgeInsets.fromLTRB(20, 12, 20, 0);

  Timer? _timer;
  int _secondsLeft = _totalSeconds;
  bool _isLeaving = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(_tick, (_) => _onTick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onTick() {
    if (!mounted) return;
    if (_secondsLeft <= 1) {
      _openEvent();
      return;
    }
    setState(() => _secondsLeft--);
  }

  void _openEvent() {
    if (_isLeaving || !mounted) return;
    _isLeaving = true;
    _timer?.cancel();
    AppToast.doneToast('create_review_sent'.tr());
    context.go(AppRoutes.eventDetails, extra: widget.args.eventId);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _openEvent();
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: Scaffold(
          backgroundColor: AppColors.pageBackground,
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      CheckoutRedirectScreenHero(
                        semanticLabel: 'create_sending_title'.tr(),
                        centerIcon: Assets.icons.sendIc.svg(
                          width: _iconSize,
                          height: _iconSize,
                          matchTextDirection: true,
                          colorFilter: const ColorFilter.mode(
                            AppColors.primary,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      Padding(
                        padding: _messagePadding,
                        child: CreateEventSendingScreenMessage(
                          guests: widget.args.guests,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: _bottomPadding,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CreateEventSendingScreenCountdown(
                        secondsLeft: _secondsLeft,
                        totalSeconds: _totalSeconds,
                      ),
                      _CreateEventSendingScreenOpenNow(onTap: _openEvent),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreateEventSendingScreenOpenNow extends StatelessWidget {
  const _CreateEventSendingScreenOpenNow({required this.onTap});

  final VoidCallback onTap;

  static const double _height = 48;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: _height,
          child: Center(
            child: Text(
              'create_sending_open_now'.tr(),
              style: AppTextStyle.outfitMedium14.copyWith(
                color: AppColors.ink,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
