// starred_entries_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'journal_provider.dart';
import 'journal_entry.dart';
import 'package:intl/intl.dart';

class StarredEntriesScreen extends StatelessWidget {
  const StarredEntriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JournalProvider>(context);
    final starred = provider.starredEntries;
    final fmt = DateFormat('EEE, dd MMM yyyy');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Starred Entries"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: starred.isEmpty
          ? const Center(
              child: Text("No starred entries yet.\nTap the star on any entry to pin it here.",
                  textAlign: TextAlign.center),
            )
          : ListView.builder(
              itemCount: starred.length,
              itemBuilder: (context, index) {
                final JournalEntry entry = starred[index];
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
                        entry.isStarred ? Icons.star : Icons.star_border,
                      ),
                      onPressed: () => provider.toggleStarred(entry),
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
