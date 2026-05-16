import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/aura_mode.dart';
import '../providers/aura_provider.dart';
import '../providers/history_provider.dart';
import '../widgets/aura_dial.dart';
import '../widgets/glass_card.dart';
import '../widgets/particle_field.dart';
import '../utils/storage_service.dart';
import 'dashboard_screen.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final TextEditingController _wordController = TextEditingController();

  @override
  void dispose() {
    _wordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auraProvider = Provider.of<AuraProvider>(context);
    final historyProvider = Provider.of<HistoryProvider>(context, listen: false);
    final palette = auraProvider.currentPalette;

    return Scaffold(
      backgroundColor: palette.background,
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 1000),
        color: palette.background,
        child: Stack(
          children: [
            ParticleField(
              color: palette.particleColor,
              speedMultiplier: _getSpeedForMode(auraProvider.currentMode),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: constraints.maxHeight),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20),
                            _buildHeader(auraProvider.userName),
                            const SizedBox(height: 40),
                            Center(
                              child: Column(
                                children: [
                                  Text(
                                    auraProvider.currentMode.name,
                                    style: GoogleFonts.playfairDisplay(
                                      color: palette.primary,
                                      fontSize: 40,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 8,
                                    ),
                                  ).animate(key: ValueKey(auraProvider.currentMode)).fadeIn().scale(),
                                  const SizedBox(height: 8),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 20),
                                    child: Text(
                                      auraProvider.currentMode.description,
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: Colors.white.withValues(alpha: 0.6),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 40),
                                  SizedBox(
                                    height: 300,
                                    width: 300,
                                    child: AuraDial(
                                      accentColor: palette.primary,
                                      initialMode: auraProvider.currentMode,
                                      onModeChanged: (mode) {
                                        auraProvider.updateMode(mode);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 40),
                            _buildEnergySlider(auraProvider),
                            const SizedBox(height: 32),
                            Text(
                              "DAILY INTENTION",
                              style: GoogleFonts.inter(
                                color: Colors.white.withValues(alpha: 0.5),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 12),
                            GlassCard(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              child: TextField(
                                controller: _wordController,
                                style: GoogleFonts.inter(color: Colors.white),
                                textAlign: TextAlign.center,
                                decoration: InputDecoration(
                                  hintText: "One word to define your energy...",
                                  hintStyle: GoogleFonts.inter(color: Colors.white.withValues(alpha: 0.3)),
                                  border: InputBorder.none,
                                ),
                                onChanged: (val) => auraProvider.updateOneWord(val),
                              ),
                            ),
                            const SizedBox(height: 40),
                            _buildSetAuraButton(context, auraProvider, historyProvider),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _getSpeedForMode(AuraMode mode) {
    switch (mode) {
      case AuraMode.fire:
      case AuraMode.surge:
        return 2.5;
      case AuraMode.storm:
        return 2.0;
      case AuraMode.voidMode:
      case AuraMode.fog:
        return 0.3;
      default:
        return 1.0;
    }
  }

  Widget _buildHeader(String name) {
    final hour = DateTime.now().hour;
    String greeting = "Good Morning";
    if (hour >= 12 && hour < 17) greeting = "Good Afternoon";
    if (hour >= 17) greeting = "Good Evening";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$greeting, $name",
          style: GoogleFonts.inter(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 16,
            fontWeight: FontWeight.w300,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          DateFormat('EEEE, MMMM d').format(DateTime.now()),
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildEnergySlider(AuraProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "ENERGY LEVEL",
              style: GoogleFonts.inter(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            Text(
              "${provider.energyLevel}%",
              style: GoogleFonts.inter(
                color: provider.currentPalette.primary,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: provider.currentPalette.primary,
            inactiveTrackColor: provider.currentPalette.primary.withValues(alpha: 0.1),
            thumbColor: Colors.white,
            overlayColor: provider.currentPalette.primary.withValues(alpha: 0.2),
            trackHeight: 12,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
          ),
          child: Slider(
            value: provider.energyLevel.toDouble(),
            min: 0,
            max: 100,
            onChanged: (val) => provider.updateEnergyLevel(val.toInt()),
          ),
        ),
      ],
    );
  }

  Widget _buildSetAuraButton(BuildContext context, AuraProvider provider, HistoryProvider history) {
    return GestureDetector(
      onTap: () async {
        final entry = provider.createEntry();
        await history.addEntry(entry);
        await StorageService.setOnboardingComplete();
        
        if (!context.mounted) return;
        
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => const DashboardScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 1000),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        height: 64,
        decoration: BoxDecoration(
          color: provider.currentPalette.primary,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: provider.currentPalette.primary.withValues(alpha: 0.4),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: Text(
            "SET MY AURA",
            style: GoogleFonts.inter(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
            ),
          ),
        ),
      ),
    );
  }
}
