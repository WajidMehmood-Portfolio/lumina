import 'dart:math';
import 'package:flutter/material.dart';

class ParticleField extends StatefulWidget {
  final Color color;
  final int count;
  final double speedMultiplier;

  const ParticleField({
    super.key,
    required this.color,
    this.count = 200,
    this.speedMultiplier = 1.0,
  });

  @override
  State<ParticleField> createState() => _ParticleFieldState();
}

class _ParticleFieldState extends State<ParticleField>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Particle> _particles;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
    _particles = List.generate(widget.count, (index) => _createParticle());
  }

  Particle _createParticle() {
    return Particle(
      position: Offset(
        _random.nextDouble(),
        _random.nextDouble(),
      ),
      size: _random.nextDouble() * 3 + 1,
      speed: _random.nextDouble() * 0.02 + 0.005,
      opacity: _random.nextDouble() * 0.5 + 0.2,
      angle: _random.nextDouble() * pi * 2,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        for (var particle in _particles) {
          particle.update(widget.speedMultiplier);
        }
        return CustomPaint(
          painter: ParticlePainter(
            particles: _particles,
            color: widget.color,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class Particle {
  Offset position;
  double size;
  double speed;
  double opacity;
  double angle;

  Particle({
    required this.position,
    required this.size,
    required this.speed,
    required this.opacity,
    required this.angle,
  });

  void update(double speedMultiplier) {
    position += Offset(
      cos(angle) * speed * speedMultiplier,
      sin(angle) * speed * speedMultiplier,
    );

    if (position.dx < 0) position = Offset(1.0, position.dy);
    if (position.dx > 1) position = Offset(0.0, position.dy);
    if (position.dy < 0) position = Offset(position.dx, 1.0);
    if (position.dy > 1) position = Offset(position.dx, 0.0);
  }
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final Color color;

  ParticlePainter({required this.particles, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (var particle in particles) {
      paint.color = color.withValues(alpha: particle.opacity);
      canvas.drawCircle(
        Offset(
          particle.position.dx * size.width,
          particle.position.dy * size.height,
        ),
        particle.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
