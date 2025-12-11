import 'package:notes_app_serverpod_server/src/generated/notes/note.dart';
import 'package:serverpod/serverpod.dart';

class NoteEndpoint extends Endpoint {
  Stream<List<Note>> getNotes(Session session) async* {
    yield await Note.db.find(
      session,
      orderBy: (t) => t.date,
      orderDescending: true,
    );
  }

  Future<Note> insertNote(Session session, Note note) async {
    return await Note.db.insertRow(session, note);
  }

  Future<void> deleteNote(Session session, int noteId) async {
    final note = await Note.db.findById(session, noteId);
    if (note == null) return;

    await Note.db.deleteRow(session, note);
  }
}
