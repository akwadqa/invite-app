import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:invit/src/resourses/color_manager/app_colors.dart';

/// The app's map pin (primary color with the accent dot), drawn once as a
/// map marker icon, or as a widget through [MapPinIconView].
abstract class MapPinIcon {
  static const double width = 34;
  static const double height = 42;

  // The pin is designed on a 24×30 grid.
  static const double _gridWidth = 24;
  static const double _gridHeight = 30;
  static const Offset _dotCenter = Offset(12, 11);
  static const double _dotRadius = 4;

  /// Draws the pin on its 24×30 grid.
  static void _paintPin(Canvas canvas) {
    final paint = Paint()..isAntiAlias = true;

    paint.color = AppColors.primary;
    canvas.drawPath(
      Path()
        ..moveTo(12, 29)
        ..cubicTo(12, 29, 2, 19, 2, 11)
        ..arcToPoint(
          const Offset(22, 11),
          radius: const Radius.circular(10),
          clockwise: true,
        )
        ..cubicTo(22, 19, 12, 29, 12, 29)
        ..close(),
      paint,
    );
    paint.color = AppColors.accent;
    canvas.drawCircle(_dotCenter, _dotRadius, paint);
  }

  static Future<BitmapDescriptor> create({required double pixelRatio}) async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)
      ..scale(
        pixelRatio * width / _gridWidth,
        pixelRatio * height / _gridHeight,
      );
    _paintPin(canvas);

    final image = await recorder.endRecording().toImage(
      (width * pixelRatio).round(),
      (height * pixelRatio).round(),
    );
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    return BitmapDescriptor.bytes(
      bytes!.buffer.asUint8List(),
      imagePixelRatio: pixelRatio,
      width: width,
      height: height,
    );
  }
}

/// The same pin as [MapPinIcon], as a widget.
class MapPinIconView extends StatelessWidget {
  const MapPinIconView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(MapPinIcon.width, MapPinIcon.height),
      painter: _MapPinPainter(),
    );
  }
}

class _MapPinPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(
      size.width / MapPinIcon._gridWidth,
      size.height / MapPinIcon._gridHeight,
    );
    MapPinIcon._paintPin(canvas);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
