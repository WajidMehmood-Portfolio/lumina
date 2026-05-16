import 'dart:math';
import 'package:flutter/material.dart';
import '../models/aura_mode.dart';

class AuraDial extends StatefulWidget {
  final Function(AuraMode) onModeChanged;
  final AuraMode initialMode;
  final Color accentColor;

  const AuraDial({
    super.key,
    required this.onModeChanged,
    required this.initialMode,
    required this.accentColor,
  });

  @override
  State<AuraDial> createState() => _AuraDialState();
}

class _AuraDialState extends State<AuraDial> with SingleTickerProviderStateMixin {
  late double _rotation;
  late AuraMode _currentMode;
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _currentMode = widget.initialMode;
    _rotation = _getRotationForMode(_currentMode);
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  double _getRotationForMode(AuraMode mode) {
    return (mode.index * (2 * pi / 8));
  }

  void _snapToClosestMode() {
    final double sector = 2 * pi / 8;
    int index = ((_rotation % (2 * pi)) / sector).round() % 8;
    if (index < 0) index += 8;
    
    AuraMode newMode = AuraMode.values[index];
    
    _animation = Tween<double>(
      begin: _rotation,
      end: index * sector,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _animation.addListener(() {
      setState(() {
        _rotation = _animation.value;
      });
    });

    _animationController.forward(from: 0).then((_) {
      if (newMode != _currentMode) {
        _currentMode = newMode;
        widget.onModeChanged(newMode);
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        final renderBox = context.findRenderObject() as RenderBox;
        final center = renderBox.size.center(Offset.zero);
        final position = details.localPosition;
        final angle = atan2(position.dy - center.dy, position.dx - center.dx);
        setState(() {
          _rotation = angle + pi / 2; // Adjust for top start
        });
      },
      onPanEnd: (_) => _snapToClosestMode(),
      child: CustomPaint(
        size: const Size(300, 300),
        painter: DialPainter(
          rotation: _rotation,
          currentMode: _currentMode,
          accentColor: widget.accentColor,
        ),
      ),
    );
  }
}

class DialPainter extends CustomPainter {
  final double rotation;
  final AuraMode currentMode;
  final Color accentColor;

  DialPainter({
    required this.rotation,
    required this.currentMode,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = accentColor.withValues(alpha: 0.3);

    // Draw main circle
    canvas.drawCircle(center, radius, paint);

    // Draw indicators for each mode
    for (int i = 0; i < 8; i++) {
      final angle = (i * (2 * pi / 8)) - pi / 2;
      final offset = Offset(
        center.dx + (radius - 10) * cos(angle),
        center.dy + (radius - 10) * sin(angle),
      );
      
      final indicatorPaint = Paint()
        ..style = PaintingStyle.fill
        ..color = (i == currentMode.index) ? accentColor : accentColor.withValues(alpha: 0.2);
      
      canvas.drawCircle(offset, i == currentMode.index ? 8 : 4, indicatorPaint);
    }

    // Draw selector hand
    final handPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round
      ..color = accentColor;

    final handAngle = rotation - pi / 2;
    canvas.drawLine(
      center,
      Offset(
        center.dx + (radius - 30) * cos(handAngle),
        center.dy + (radius - 30) * sin(handAngle),
      ),
      handPaint,
    );

    // Draw center hub
    canvas.drawCircle(center, 15, Paint()..color = accentColor);
    canvas.drawCircle(center, 10, Paint()..color = Colors.black);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
