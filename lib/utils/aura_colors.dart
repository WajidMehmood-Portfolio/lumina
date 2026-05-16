import 'package:flutter/material.dart';
import '../models/aura_mode.dart';

class AuraColors {
  static const Map<AuraMode, AuraPalette> palettes = {
    AuraMode.fire: AuraPalette(
      primary: Color(0xFFFF4D00),
      secondary: Color(0xFFFF2D00),
      accent: Color(0xFFFFD700),
      background: Color(0xFF1A0500),
      textColor: Colors.white,
      particleColor: Color(0xFFFF8A00),
    ),
    AuraMode.flow: AuraPalette(
      primary: Color(0xFF00E5FF),
      secondary: Color(0xFF007BFF),
      accent: Color(0xFF00FFC2),
      background: Color(0xFF000B1A),
      textColor: Colors.white,
      particleColor: Color(0xFF00B2FF),
    ),
    AuraMode.storm: AuraPalette(
      primary: Color(0xFF9D00FF),
      secondary: Color(0xFF4B0082),
      accent: Color(0xFFE0B0FF),
      background: Color(0xFF0A001A),
      textColor: Colors.white,
      particleColor: Color(0xFFBF00FF),
    ),
    AuraMode.glow: AuraPalette(
      primary: Color(0xFFFFD700),
      secondary: Color(0xFFFFA500),
      accent: Color(0xFFFFFACD),
      background: Color(0xFF1A1400),
      textColor: Colors.white,
      particleColor: Color(0xFFFFE600),
    ),
    AuraMode.fog: AuraPalette(
      primary: Color(0xFF9E9E9E),
      secondary: Color(0xFF616161),
      accent: Color(0xFFE0E0E0),
      background: Color(0xFF0F0F0F),
      textColor: Colors.white,
      particleColor: Color(0xFFBDBDBD),
    ),
    AuraMode.bloom: AuraPalette(
      primary: Color(0xFFFF69B4),
      secondary: Color(0xFFFF1493),
      accent: Color(0xFFFFC0CB),
      background: Color(0xFF1A000D),
      textColor: Colors.white,
      particleColor: Color(0xFFFF85C1),
    ),
    AuraMode.voidMode: AuraPalette(
      primary: Color(0xFF2C3E50),
      secondary: Color(0xFF000000),
      accent: Color(0xFF7F8C8D),
      background: Color(0xFF000000),
      textColor: Colors.white,
      particleColor: Color(0xFF1C1C1C),
    ),
    AuraMode.surge: AuraPalette(
      primary: Color(0xFF32CD32),
      secondary: Color(0xFF00FF00),
      accent: Color(0xFFADFF2F),
      background: Color(0xFF051A00),
      textColor: Colors.white,
      particleColor: Color(0xFF7FFF00),
    ),
  };

  static AuraPalette getPalette(AuraMode mode) => palettes[mode]!;
}
