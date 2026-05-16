import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/aura_provider.dart';
import '../providers/history_provider.dart';
import '../widgets/glass_card.dart';
import '../widgets/particle_field.dart';
import '../widgets/animated_tab_bar.dart';
import '../models/aura_mode.dart';
import 'splash_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    final auraProvider = Provider.of<AuraProvider>(context, listen: false);
    _nameController = TextEditingController(text: auraProvider.userName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    "PROFILE",
                    style: GoogleFonts.playfairDisplay(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 40),
                  _buildProfileSection(auraProvider),
                  const SizedBox(height: 32),
                  _buildStatsSection(historyProvider, palette),
                  const SizedBox(height: 32),
                  _buildSettingsSection(context, auraProvider, historyProvider),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedTabBar(
              currentIndex: 2,
              accentColor: palette.primary,
              onTap: (index) {
                if (index == 2) return;
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection(AuraProvider aura) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "NAME",
            style: GoogleFonts.inter(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _nameController,
            style: GoogleFonts.playfairDisplay(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            onSubmitted: (val) => aura.updateUserName(val),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.1, end: 0);
  }

  Widget _buildStatsSection(HistoryProvider history, AuraPalette palette) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                "TOTAL ENTRIES",
                history.history.length.toString(),
                palette.primary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                "CURRENT STREAK",
                history.streak.toString(),
                palette.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildStatCard(
          "MOST USED AURA",
          history.mostUsedMode.name,
          palette.primary,
          fullWidth: true,
        ),
      ],
    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildStatCard(String label, String value, Color color, {bool fullWidth = false}) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.playfairDisplay(
              color: color,
              fontSize: fullWidth ? 28 : 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, AuraProvider aura, HistoryProvider history) {
    return Column(
      children: [
        _buildSettingTile(
          "Theme Mode",
          aura.isDarkMode ? "DARK" : "LIGHT",
          Icons.brightness_4_rounded,
          () => aura.toggleTheme(),
        ),
        const SizedBox(height: 16),
        _buildSettingTile(
          "Reset All Data",
          "DANGER ZONE",
          Icons.delete_forever_rounded,
          () => _showResetDialog(context, history),
          color: Colors.redAccent,
        ),
      ],
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildSettingTile(String title, String value, IconData icon, VoidCallback onTap, {Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icon, color: color ?? Colors.white.withValues(alpha: 0.7)),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
            Text(
              value,
              style: GoogleFonts.inter(
                color: color ?? Colors.white.withValues(alpha: 0.5),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context, HistoryProvider history) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text(
          "Reset All Data?",
          style: GoogleFonts.playfairDisplay(color: Colors.white),
        ),
        content: Text(
          "This will delete all your aura history and settings. This action cannot be undone.",
          style: GoogleFonts.inter(color: Colors.white.withValues(alpha: 0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("CANCEL", style: GoogleFonts.inter(color: Colors.white)),
          ),
          TextButton(
            onPressed: () async {
              await history.clearHistory();
              if (!context.mounted) return;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const SplashScreen()),
                (route) => false,
              );
            },
            child: Text("RESET", style: GoogleFonts.inter(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }
}
