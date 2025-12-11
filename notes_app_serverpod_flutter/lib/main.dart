import 'package:flutter/material.dart';
import 'package:notes_app_serverpod_flutter/core/client_service.dart';
import 'package:notes_app_serverpod_flutter/notes/controller/notes_controller.dart';
import 'package:notes_app_serverpod_flutter/notes/presentation/all_notes.dart';
import 'package:provider/provider.dart';

void main() {
  ClientService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes App Serverpod',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ChangeNotifierProvider(
        create: (_) => NotesController(),
        child: const AllNotes(),
      ),
    );
  }
}
