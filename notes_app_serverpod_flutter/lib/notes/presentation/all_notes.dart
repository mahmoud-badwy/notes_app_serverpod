import 'package:flutter/material.dart';
import 'package:notes_app_serverpod_client/notes_app_serverpod_client.dart';
import 'package:notes_app_serverpod_flutter/notes/controller/notes_controller.dart';
import 'package:provider/provider.dart';

class AllNotes extends StatelessWidget {
  const AllNotes({super.key});

  @override
  Widget build(BuildContext context) {
    final NotesController controller = Provider.of<NotesController>(context);
    final NotesController controllerF = Provider.of<NotesController>(
      context,
      listen: false,
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Notes'),
        actions: [
          IconButton(
            onPressed: () => controllerF.insertNote(context),
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: StreamBuilder<List<Note>>(
        stream: controller.listenToAllNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No notes available.'));
          } else {
            final notes = snapshot.data!;
            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return ListTile(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(note.text),
                      Text(
                        "by ${note.author}",
                        style: TextStyle(
                          color: Colors.deepPurple[200],
                        ),
                      ),
                    ],
                  ),
                  subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text(note.description ?? ""),
                      Text(note.date.toString()),
                    ],
                  ),
                  trailing: IconButton(
                    onPressed: () => controllerF.deleteNote(note.id!),
                    icon: Icon(Icons.delete),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}

Future<dynamic> addNewNoteDialog(
  BuildContext context,
  Future<Null> Function(String, String, String) onNoteAdded,
) {
  final TextEditingController noteText = TextEditingController();
  final TextEditingController auther = TextEditingController();
  final TextEditingController details = TextEditingController();
  return showDialog(
    context: context,
    builder: (_) {
      return AlertDialog.adaptive(
        title: Text("Add New Note"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: noteText,
              decoration: InputDecoration(
                hintText: 'Enter note text',
              ),
            ),
            TextField(
              controller: auther,
              decoration: InputDecoration(
                hintText: 'Enter author name',
              ),
            ),

            TextField(
              controller: details,
              decoration: InputDecoration(
                hintText: 'Enter details',
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () =>
                onNoteAdded(noteText.text, auther.text, details.text),
            child: Text('Add'),
          ),
        ],
      );
    },
  );
}
