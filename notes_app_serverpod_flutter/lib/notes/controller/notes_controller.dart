import 'package:flutter/material.dart';
import 'package:notes_app_serverpod_client/notes_app_serverpod_client.dart';
import 'package:notes_app_serverpod_flutter/core/client_service.dart';
import 'package:notes_app_serverpod_flutter/notes/presentation/all_notes.dart';

class NotesController extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Stream<List<Note>> listenToAllNotes() {
    return ClientService.client.note.getNotes();
  }

  Future<void> insertNote(BuildContext context) async {
    addNewNoteDialog(
      context,
      (note, auther) async {
        _isLoading = true;
        notifyListeners();
        final newNote = Note(
          text: note,
          description: 'This is a newly added note.',
          date: DateTime.now(),
          author: auther == '' ? 'Mahmoud' : auther,
        );
        await ClientService.client.note
            .insertNote(
              newNote,
            )
            .then(
              (value) {
                if (context.mounted) {
                  Navigator.of(context).pop();
                }

                _isLoading = false;
                notifyListeners();
              },
            );
      },
    );
  }

  Future<void> deleteNote(int noteId) async {
    _isLoading = true;
    notifyListeners();

    await ClientService.client.note.deleteNote(
      noteId,
    );
    _isLoading = false;
    notifyListeners();
  }
}
