import 'package:flutter/material.dart';

enum AuraMode {
  fire,
  flow,
  storm,
  glow,
  fog,
  bloom,
  voidMode,
  surge,
}

class AuraPalette {
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color background;
  final Color textColor;
  final Color particleColor;

  const AuraPalette({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.background,
    required this.textColor,
    required this.particleColor,
  });
}

extension AuraModeExtension on AuraMode {
  String get name {
    switch (this) {
      case AuraMode.fire: return 'FIRE';
      case AuraMode.flow: return 'FLOW';
      case AuraMode.storm: return 'STORM';
      case AuraMode.glow: return 'GLOW';
      case AuraMode.fog: return 'FOG';
      case AuraMode.bloom: return 'BLOOM';
      case AuraMode.voidMode: return 'VOID';
      case AuraMode.surge: return 'SURGE';
    }
  }

  String get description {
    switch (this) {
      case AuraMode.fire: return 'Intense, driven, ambitious';
      case AuraMode.flow: return 'Calm productivity, in the zone';
      case AuraMode.storm: return 'Anxious, overwhelmed, electric';
      case AuraMode.glow: return 'Happy, social, warm';
      case AuraMode.fog: return 'Tired, disconnected, low energy';
      case AuraMode.bloom: return 'Hopeful, creative, inspired';
      case AuraMode.voidMode: return 'Introspective, quiet, still';
      case AuraMode.surge: return 'Excited, energized, unstoppable';
    }
  }
}
