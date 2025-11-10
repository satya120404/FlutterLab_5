// saved_entries_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'journal_provider.dart';
import 'journal_entry.dart';
import 'package:intl/intl.dart';

class SavedEntriesScreen extends StatelessWidget {
  const SavedEntriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JournalProvider>(context);
    final saved = provider.savedEntries;
    final fmt = DateFormat('EEE, dd MMM yyyy');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved for Later"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: saved.isEmpty
          ? const Center(
              child: Text("No entries saved for later.\nBookmark entries to revisit them.",
                  textAlign: TextAlign.center),
            )
          : ListView.builder(
              itemCount: saved.length,
              itemBuilder: (context, index) {
                final JournalEntry entry = saved[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  child: ListTile(
                    title: Text(
                      entry.title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "${fmt.format(entry.date)} • Mood: ${entry.mood}",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        entry.isSaved ? Icons.bookmark : Icons.bookmark_border,
                      ),
                      onPressed: () => provider.toggleSaved(entry),
                    ),
                    onTap: () {
                      // TODO: Navigate to entry details screen
                    },
                  ),
                );
              },
            ),
    );
  }
}
