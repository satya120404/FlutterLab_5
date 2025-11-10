// all_entries_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'journal_provider.dart';
import 'journal_entry.dart';

class AllEntriesScreen extends StatelessWidget {
  const AllEntriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<JournalProvider>();
    final entries = provider.allEntries;
    final fmt = DateFormat('EEE, dd MMM yyyy');

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Entries'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: entries.isEmpty
          ? const Center(
              child: Text(
                "No journal entries yet.\nTap + to add your first entry.",
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              itemCount: entries.length,
              itemBuilder: (context, i) {
                final JournalEntry e = entries[i];
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  child: ListTile(
                    title: Text(
                      e.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Text("${fmt.format(e.date)} • Mood: ${e.mood}\n${e.content}",
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    isThreeLine: true,
                    trailing: Wrap(
                      spacing: 6,
                      children: [
                        IconButton(
                          tooltip: e.isStarred ? 'Unstar' : 'Star',
                          icon: Icon(e.isStarred ? Icons.star : Icons.star_border),
                          onPressed: () => provider.toggleStarred(e),
                        ),
                        IconButton(
                          tooltip: e.isSaved ? 'Unsave' : 'Save for later',
                          icon: Icon(e.isSaved ? Icons.bookmark : Icons.bookmark_border),
                          onPressed: () => provider.toggleSaved(e),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => provider.deleteEntry(e.id),
                        ),
                      ],
                    ),
                    onTap: () {
                      // Optional: navigate to a details page if you create one
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddEntrySheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _openAddEntrySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => const _AddEntrySheet(),
    );
  }
}

class _AddEntrySheet extends StatefulWidget {
  const _AddEntrySheet();

  @override
  State<_AddEntrySheet> createState() => _AddEntrySheetState();
}

class _AddEntrySheetState extends State<_AddEntrySheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();
  String _mood = 'Calm';
  DateTime _date = DateTime.now();

  final _moods = const ['Calm', 'Happy', 'Anxious', 'Sad', 'Grateful', 'Stressed'];

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, bottom + 16),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('New Journal Entry', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            TextFormField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder()),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter a title' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _contentCtrl,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Content', border: OutlineInputBorder()),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter some content' : null,
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _mood,
                  items: _moods.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
                  onChanged: (v) => setState(() => _mood = v ?? _mood),
                  decoration: const InputDecoration(labelText: 'Mood', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.date_range),
                  label: Text(DateFormat('dd MMM yyyy').format(_date)),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _date,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) setState(() => _date = picked);
                  },
                ),
              ),
            ]),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<JournalProvider>().addEntry(
                          title: _titleCtrl.text.trim(),
                          content: _contentCtrl.text.trim(),
                          mood: _mood,
                          date: _date,
                        );
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add Entry'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
