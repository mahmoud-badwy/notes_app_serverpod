import 'package:flutter/material.dart';
import 'package:notes_app_serverpod_client/notes_app_serverpod_client.dart';
import 'package:notes_app_serverpod_flutter/notes/controller/notes_controller.dart';
import 'package:provider/provider.dart';

class AllNotes extends StatelessWidget {
  const AllNotes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Notes'),
      ),
      body: StreamBuilder<List<Note>>(
        stream: Provider.of<NotesController>(context).listenToAllNotes(),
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
                  title: Text(note.text),
                  subtitle: Text(note.description ?? ""),
                );
              },
            );
          }
        },
      ),
    );
  }
}
