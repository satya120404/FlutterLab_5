// journal_provider.dart
import 'package:flutter/foundation.dart';
import 'journal_entry.dart';
import 'package:uuid/uuid.dart';

class JournalProvider extends ChangeNotifier {
  final List<JournalEntry> _entries = [];
  final _uuid = const Uuid();

  List<JournalEntry> get allEntries => List.unmodifiable(_entries);
  List<JournalEntry> get starredEntries => _entries.where((e) => e.isStarred).toList();
  List<JournalEntry> get savedEntries => _entries.where((e) => e.isSaved).toList();

  void addEntry({
    required String title,
    required String content,
    required String mood,
    required DateTime date,
  }) {
    _entries.insert(
      0,
      JournalEntry(
        id: _uuid.v4(),
        title: title,
        content: content,
        mood: mood,
        date: date,
      ),
    );
    notifyListeners();
  }

  void deleteEntry(String id) {
    _entries.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void toggleStarred(JournalEntry entry) {
    entry.isStarred = !entry.isStarred;
    notifyListeners();
  }

  void toggleSaved(JournalEntry entry) {
    entry.isSaved = !entry.isSaved;
    notifyListeners();
  }
}
