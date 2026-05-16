import 'package:flutter/material.dart';
import '../models/aura_mode.dart';
import '../models/aura_entry.dart';
import '../utils/aura_colors.dart';
import '../utils/storage_service.dart';

class AuraProvider with ChangeNotifier {
  AuraMode _currentMode = AuraMode.flow;
  int _energyLevel = 50;
  String _oneWord = "";
  String _userName = "Seeker";
  bool _isDarkMode = true;

  AuraMode get currentMode => _currentMode;
  int get energyLevel => _energyLevel;
  String get oneWord => _oneWord;
  String get userName => _userName;
  bool get isDarkMode => _isDarkMode;
  AuraPalette get currentPalette => AuraColors.getPalette(_currentMode);

  AuraProvider() {
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    _userName = await StorageService.getUserName() ?? "Seeker";
    notifyListeners();
  }

  void updateMode(AuraMode mode) {
    _currentMode = mode;
    notifyListeners();
  }

  void updateEnergyLevel(int level) {
    _energyLevel = level;
    notifyListeners();
  }

  void updateOneWord(String word) {
    _oneWord = word;
    notifyListeners();
  }

  void updateUserName(String name) {
    _userName = name;
    StorageService.setUserName(name);
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  AuraEntry createEntry() {
    return AuraEntry(
      mode: _currentMode,
      energyLevel: _energyLevel,
      oneWord: _oneWord,
      timestamp: DateTime.now(),
    );
  }
}
