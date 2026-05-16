import 'package:flutter/material.dart';
import '../models/aura_entry.dart';
import '../models/aura_mode.dart';
import '../utils/storage_service.dart';

class HistoryProvider with ChangeNotifier {
  List<AuraEntry> _history = [];

  List<AuraEntry> get history => _history;

  HistoryProvider() {
    loadHistory();
  }

  Future<void> loadHistory() async {
    _history = await StorageService.getHistory();
    notifyListeners();
  }

  Future<void> addEntry(AuraEntry entry) async {
    _history.insert(0, entry);
    await StorageService.saveHistory(_history);
    notifyListeners();
  }

  int get streak {
    if (_history.isEmpty) return 0;
    int streak = 0;
    DateTime today = DateTime.now();
    DateTime lastDate = DateTime(today.year, today.month, today.day);

    for (var entry in _history) {
      DateTime entryDate = DateTime(
        entry.timestamp.year,
        entry.timestamp.month,
        entry.timestamp.day,
      );
      if (entryDate == lastDate) {
        streak++;
        lastDate = lastDate.subtract(const Duration(days: 1));
      } else if (entryDate.isBefore(lastDate)) {
        break;
      }
    }
    return streak;
  }

  AuraMode get mostUsedMode {
    if (_history.isEmpty) return AuraMode.flow;
    final Map<AuraMode, int> counts = {};
    for (var entry in _history) {
      counts[entry.mode] = (counts[entry.mode] ?? 0) + 1;
    }
    return counts.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  }

  List<int> get last14DaysEnergy {
    final List<int> energy = List.filled(14, 0);
    final now = DateTime.now();
    for (var entry in _history) {
      final diff = now.difference(entry.timestamp).inDays;
      if (diff >= 0 && diff < 14) {
        energy[13 - diff] = entry.energyLevel;
      }
    }
    return energy;
  }

  Future<void> clearHistory() async {
    _history = [];
    await StorageService.clearAll();
    notifyListeners();
  }
}
