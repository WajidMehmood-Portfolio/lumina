import 'package:flutter/material.dart';

class EnergyChart extends StatelessWidget {
  final List<int> data;
  final Color color;

  const EnergyChart({
    super.key,
    required this.data,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, 150),
      painter: ChartPainter(data: data, color: color),
    );
  }
}

class ChartPainter extends CustomPainter {
  final List<int> data;
  final Color color;

  ChartPainter({required this.data, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.length < 2) return;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withValues(alpha: 0.5), color.withValues(alpha: 0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();
    final fillPath = Path();

    final stepX = size.width / (data.length - 1);
    
    path.moveTo(0, size.height - (data[0] / 100 * size.height));
    fillPath.moveTo(0, size.height);
    fillPath.lineTo(0, size.height - (data[0] / 100 * size.height));

    for (int i = 0; i < data.length - 1; i++) {
      final x1 = i * stepX;
      final y1 = size.height - (data[i] / 100 * size.height);
      final x2 = (i + 1) * stepX;
      final y2 = size.height - (data[i + 1] / 100 * size.height);

      final cx = (x1 + x2) / 2;
      
      path.cubicTo(cx, y1, cx, y2, x2, y2);
      fillPath.cubicTo(cx, y1, cx, y2, x2, y2);
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
