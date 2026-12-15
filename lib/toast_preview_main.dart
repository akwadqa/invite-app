import 'package:flutter/material.dart';
import 'package:invit/src/core/shared_widgets/toast_preview/toast_variants.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';
import 'package:toastification/toastification.dart';

const _variant = String.fromEnvironment('V', defaultValue: 'ALL');
const _kind = String.fromEnvironment('K', defaultValue: 'error');
const _ar = bool.fromEnvironment('AR');

String _msg(ToastKind k) => switch (k) {
  ToastKind.error =>
    _ar
        ? 'تعذر إرسال الدعوة، حاول مرة أخرى لاحقاً'
        : 'Could not send the invitation, please try again later',
  ToastKind.success => _ar ? 'تم إرسال الدعوة بنجاح' : 'Invitation sent successfully',
  ToastKind.info =>
    _ar ? 'سيتم إشعار الضيوف قريباً' : 'Guests will be notified shortly',
};

void main() => runApp(const _App());

class _App extends StatelessWidget {
  const _App();
  @override
  Widget build(BuildContext context) => ToastificationWrapper(
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (c, child) => Directionality(
        textDirection: _ar ? TextDirection.rtl : TextDirection.ltr,
        child: child!,
      ),
      home: const _Page(),
    ),
  );
}

class _Page extends StatefulWidget {
  const _Page();
  @override
  State<_Page> createState() => _PageState();
}

class _PageState extends State<_Page> {
  @override
  void initState() {
    super.initState();
    if (_variant == 'CYCLE') {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        for (final v in ['A', 'B', 'C']) {
          showVariant(v, ToastKind.error, _msg(ToastKind.error));
          await Future<void>.delayed(const Duration(seconds: 6));
        }
      });
    } else if (_variant != 'ALL') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final k = ToastKind.values.byName(_kind);
        showVariant(_variant, k, _msg(k));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: _variant != 'ALL'
          ? const SizedBox()
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 12),
                children: [
                  for (final v in ['A', 'B', 'C']) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 8),
                      child: Text(
                        'Option $v',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    for (final k in ToastKind.values) ...[
                      switch (v) {
                        'A' => ToastCardA(kind: k, message: _msg(k)),
                        'B' => ToastPillB(kind: k, message: _msg(k)),
                        _ => ToastBannerC(kind: k, message: _msg(k)),
                      },
                      const SizedBox(height: 8),
                    ],
                  ],
                ],
              ),
            ),
    );
  }
}
