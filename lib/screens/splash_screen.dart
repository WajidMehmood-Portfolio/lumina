import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/particle_field.dart';
import '../utils/storage_service.dart';
import 'setup_screen.dart';
import 'dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          const ParticleField(color: Colors.white, count: 150),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: "AURA".split('').map((char) {
                    return Text(
                      char,
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white,
                        fontSize: 80,
                        fontWeight: FontWeight.w200,
                        letterSpacing: 20,
                      ),
                    ).animate().fadeIn(duration: 800.ms).scale(
                          begin: const Offset(0.5, 0.5),
                          end: const Offset(1, 1),
                          duration: 800.ms,
                          curve: Curves.easeOutBack,
                        );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                Text(
                  "What energy are you carrying today?",
                  style: GoogleFonts.inter(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 16,
                    letterSpacing: 2,
                  ),
                ).animate().fadeIn(delay: 1500.ms, duration: 1000.ms),
                const SizedBox(height: 100),
                GestureDetector(
                  onTap: () async {
                    final isComplete = await StorageService.isOnboardingComplete();
                    if (!context.mounted) return;
                    
                    Navigator.of(context).pushReplacement(
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) => 
                          isComplete ? const DashboardScreen() : const SetupScreen(),
                        transitionsBuilder: (context, animation, secondaryAnimation, child) {
                          return FadeTransition(opacity: animation, child: child);
                        },
                        transitionDuration: const Duration(milliseconds: 1500),
                      ),
                    );
                  },
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
                    ),
                    child: Center(
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.2, 1.2),
                    duration: 2000.ms,
                    curve: Curves.easeInOut,
                  )
                  .then()
                  .scale(
                    begin: const Offset(1.2, 1.2),
                    end: const Offset(0.8, 0.8),
                    duration: 2000.ms,
                    curve: Curves.easeInOut,
                  ),
                ).animate().fadeIn(delay: 2500.ms),
                const SizedBox(height: 40),
                Text(
                  "BEGIN",
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                ).animate().fadeIn(delay: 2500.ms).shimmer(delay: 3000.ms, duration: 2000.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
