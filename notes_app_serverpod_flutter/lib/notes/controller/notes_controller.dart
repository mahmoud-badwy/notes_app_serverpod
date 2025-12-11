import 'package:flutter/material.dart';
import 'package:notes_app_serverpod_client/notes_app_serverpod_client.dart';
import 'package:notes_app_serverpod_flutter/core/client_service.dart';

class NotesController extends ChangeNotifier {
  final bool _isLoading = false;
  bool get isLoading => _isLoading;

  Stream<List<Note>> listenToAllNotes() {
    return ClientService.client.note.getNotes();
  }
}
