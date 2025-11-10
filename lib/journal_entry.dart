// journal_entry.dart
class JournalEntry {
  final String id;
  final String title;
  final String content;
  final String mood; // e.g., "Happy", "Anxious", "Grateful"
  final DateTime date;

  bool isStarred; // previously "favorite"
  bool isSaved;   // previously "wishlist"

  JournalEntry({
    required this.id,
    required this.title,
    required this.content,
    required this.mood,
    required this.date,
    this.isStarred = false,
    this.isSaved = false,
  });
}
