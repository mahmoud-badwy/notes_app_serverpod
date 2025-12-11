import 'package:notes_app_serverpod_server/src/generated/notes/note.dart';
import 'package:serverpod/serverpod.dart';

class NoteEndpoint extends Endpoint {
  Future<List<Note>> getNotes(Session session, String userId) async {
    return await Note.db.find(
      session,
      where: (t) => t.author.equals(userId),
      orderBy: (t) => t.date,
      orderDescending: true,
    );
  }

  Future<Note> insertNote(Session session, Note note) async {
    return await Note.db.insertRow(session, note);
  }
}
