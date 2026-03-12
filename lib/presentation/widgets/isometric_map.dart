import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sinport_app/core/constant/app_colors.dart';

class IsometricMapPainter extends CustomPainter {
  final double animValue;

  const IsometricMapPainter({this.animValue = 1.0});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    _drawGrid(canvas, size);

    _drawBuilding(canvas, cx - 60, cy - 20, 50, 40, 60);
    _drawBuilding(canvas, cx + 20, cy - 50, 35, 28, 45);
    _drawBuilding(canvas, cx - 20, cy + 30, 28, 22, 35);

    _drawHighlightedBuilding(canvas, cx + 10, cy - 10, 55, 44, 70);

    _drawPath(canvas, cx - 80, cy + 10, cx + 80, cy + 10);

    _drawLabel(canvas, cx - 55, cy - 65, 'Gate 2A');
    _drawLabel(canvas, cx + 20, cy + 50, 'Lounge');
  }

  void _drawGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.mapBuilding.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    final cx = size.width / 2;
    final cy = size.height / 2;

    for (int i = -5; i <= 5; i++) {
      final x1 = cx + i * 22.0;
      final y1 = cy - 80.0;
      final x2 = cx + i * 22.0 - 60;
      final y2 = cy + 40.0;
      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);

      final x3 = cx - 110 + i * 22.0;
      final y3 = cy - 80.0;
      final x4 = cx - 110 + i * 22.0 + 60;
      final y4 = cy + 40.0;
      canvas.drawLine(Offset(x3, y3), Offset(x4, y4), paint);
    }
  }

  void _drawBuilding(
    Canvas canvas,
    double x,
    double y,
    double w,
    double d,
    double h,
  ) {
    final topPaint = Paint()..color = AppColors.mapBuilding;
    final leftPaint = Paint()..color = AppColors.mapBuilding.withOpacity(0.7);
    final rightPaint = Paint()..color = AppColors.mapBuilding.withOpacity(0.5);

    final top = Path()
      ..moveTo(x, y)
      ..lineTo(x + w / 2, y - d / 2)
      ..lineTo(x + w, y)
      ..lineTo(x + w / 2, y + d / 2)
      ..close();

    final left = Path()
      ..moveTo(x, y)
      ..lineTo(x + w / 2, y + d / 2)
      ..lineTo(x + w / 2, y + d / 2 + h)
      ..lineTo(x, y + h)
      ..close();

    final right = Path()
      ..moveTo(x + w, y)
      ..lineTo(x + w / 2, y + d / 2)
      ..lineTo(x + w / 2, y + d / 2 + h)
      ..lineTo(x + w, y + h)
      ..close();

    canvas.drawPath(top, topPaint);
    canvas.drawPath(left, leftPaint);
    canvas.drawPath(right, rightPaint);
  }

  void _drawHighlightedBuilding(
    Canvas canvas,
    double x,
    double y,
    double w,
    double d,
    double h,
  ) {
    final opacity = 0.85 + 0.15 * animValue;

    final topPaint = Paint()..color = AppColors.yellow.withOpacity(opacity);
    final leftPaint = Paint()
      ..color = AppColors.yellowDark.withOpacity(opacity);
    final rightPaint = Paint()
      ..color = AppColors.yellowSoft.withOpacity(opacity * 0.5);

    final top = Path()
      ..moveTo(x, y)
      ..lineTo(x + w / 2, y - d / 2)
      ..lineTo(x + w, y)
      ..lineTo(x + w / 2, y + d / 2)
      ..close();

    final left = Path()
      ..moveTo(x, y)
      ..lineTo(x + w / 2, y + d / 2)
      ..lineTo(x + w / 2, y + d / 2 + h)
      ..lineTo(x, y + h)
      ..close();

    final right = Path()
      ..moveTo(x + w, y)
      ..lineTo(x + w / 2, y + d / 2)
      ..lineTo(x + w / 2, y + d / 2 + h)
      ..lineTo(x + w, y + h)
      ..close();

    canvas.drawPath(top, topPaint);
    canvas.drawPath(left, leftPaint);
    canvas.drawPath(right, rightPaint);

    // Arrow on top
    final arrowPaint = Paint()
      ..color = Colors.black.withOpacity(0.6)
      ..style = PaintingStyle.fill;
    final arrowX = x + w / 2;
    final arrowY = y - d / 2 - 8 - 5 * animValue;
    final arrow = Path()
      ..moveTo(arrowX, arrowY - 8)
      ..lineTo(arrowX + 6, arrowY + 2)
      ..lineTo(arrowX - 6, arrowY + 2)
      ..close();
    canvas.drawPath(arrow, arrowPaint);
  }

  void _drawPath(Canvas canvas, double x1, double y1, double x2, double y2) {
    final paint = Paint()
      ..color = AppColors.mapPath.withOpacity(0.6)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final dashed = Paint()
      ..color = AppColors.mapPath
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final pathLen = x2 - x1;
    for (double i = 0; i < pathLen; i += 12) {
      canvas.drawLine(
        Offset(x1 + i, y1),
        Offset(x1 + math.min(i + 7, pathLen), y2),
        dashed,
      );
    }
  }

  void _drawLabel(Canvas canvas, double x, double y, String text) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.white54,
          fontSize: 9,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset(x - tp.width / 2, y));
  }

  @override
  bool shouldRepaint(IsometricMapPainter oldDelegate) =>
      oldDelegate.animValue != animValue;
}

class IsometricMapWidget extends StatefulWidget {
  const IsometricMapWidget({super.key});

  @override
  State<IsometricMapWidget> createState() => _IsometricMapWidgetState();
}

class _IsometricMapWidgetState extends State<IsometricMapWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, _) => CustomPaint(
        painter: IsometricMapPainter(animValue: _anim.value),
        child: const SizedBox.expand(),
      ),
    );
  }
}
