import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/aura_mode.dart';
import '../providers/aura_provider.dart';
import '../providers/history_provider.dart';
import '../widgets/energy_chart.dart';
import '../widgets/glass_card.dart';
import '../widgets/particle_field.dart';
import '../widgets/animated_tab_bar.dart';
import '../utils/aura_colors.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auraProvider = Provider.of<AuraProvider>(context);
    final historyProvider = Provider.of<HistoryProvider>(context);
    final palette = auraProvider.currentPalette;

    return Scaffold(
      backgroundColor: palette.background,
      body: Stack(
        children: [
          ParticleField(color: palette.particleColor),
          SafeArea(
            child: CustomScrollView(
              slivers: [
                _buildSliverAppBar(palette),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildChartSection(historyProvider, palette),
                        const SizedBox(height: 32),
                        Text(
                          "TIMELINE",
                          style: GoogleFonts.inter(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
                _buildHistoryList(historyProvider),
                const SliverToBoxAdapter(child: SizedBox(height: 120)),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedTabBar(
              currentIndex: 1,
              accentColor: palette.primary,
              onTap: (index) {
                if (index == 1) return;
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(AuraPalette palette) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Text(
        "HISTORY",
        style: GoogleFonts.playfairDisplay(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
      floating: true,
    );
  }

  Widget _buildChartSection(HistoryProvider history, AuraPalette palette) {
    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "ENERGY TREND (14 DAYS)",
            style: GoogleFonts.inter(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          EnergyChart(
            data: history.last14DaysEnergy,
            color: palette.primary,
          ),
        ],
      ),
    ).animate().fadeIn().scale();
  }

  Widget _buildHistoryList(HistoryProvider history) {
    if (history.history.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(40.0),
            child: Text(
              "No entries yet.",
              style: GoogleFonts.inter(color: Colors.white.withValues(alpha: 0.3)),
            ),
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final entry = history.history[index];
          final entryPalette = AuraColors.getPalette(entry.mode);
          
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
            child: GlassCard(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 12,
                    height: 60,
                    decoration: BoxDecoration(
                      color: entryPalette.primary,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateFormat('MMM d, h:mm a').format(entry.timestamp),
                          style: GoogleFonts.inter(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          entry.mode.name,
                          style: GoogleFonts.playfairDisplay(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (entry.oneWord.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            "#${entry.oneWord.toUpperCase()}",
                            style: GoogleFonts.inter(
                              color: entryPalette.primary,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "${entry.energyLevel}%",
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "ENERGY",
                        style: GoogleFonts.inter(
                          color: Colors.white.withValues(alpha: 0.3),
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.2, end: 0);
        },
        childCount: history.history.length,
      ),
    );
  }
}
