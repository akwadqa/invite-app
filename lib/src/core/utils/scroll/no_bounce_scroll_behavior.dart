import 'package:flutter/material.dart';

/// Disables the iOS bouncing overscroll everywhere, matching Android.
class NoBounceScrollBehavior extends MaterialScrollBehavior {
  const NoBounceScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const ClampingScrollPhysics();
}
