import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'note.dart';

class NotesRepository {
  static const String _webStorageKey = 'saved_notes';

  Future<File> get _notesFile async {
    final directory = await getApplicationDocumentsDirectory();
    return File(path.join(directory.path, 'notes.json'));
  }

  Future<List<Note>> load() async {
    String contents;

    if (kIsWeb) {
      final preferences = await SharedPreferences.getInstance();
      contents = preferences.getString(_webStorageKey) ?? '[]';
    } else {
      final file = await _notesFile;

      if (!await file.exists()) {
        return [];
      }

      contents = await file.readAsString();

      if (contents.trim().isEmpty) {
        return [];
      }
    }

    try {
      final decoded = jsonDecode(contents);

      if (decoded is! List) {
        throw const FormatException(
          'Файл нотаток повинен містити список.',
        );
      }

      return decoded.map((item) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException(
            'Некоректний формат нотатки.',
          );
        }

        return Note.fromJson(item);
      }).toList();
    } on FormatException {
      rethrow;
    } on TypeError {
      throw const FormatException(
        'Не вдалося прочитати дані нотаток.',
      );
    }
  }

  Future<void> _writeNotes(List<Note> notes) async {
    final contents = const JsonEncoder.withIndent('  ').convert(
      notes.map((note) => note.toJson()).toList(),
    );

    if (kIsWeb) {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(_webStorageKey, contents);
    } else {
      final file = await _notesFile;
      await file.writeAsString(contents, flush: true);
    }
  }

  Future<void> save(Note note) async {
    final notes = await load();
    final index = notes.indexWhere((item) => item.id == note.id);

    if (index >= 0) {
      notes[index] = note;
    } else {
      notes.insert(0, note);
    }

    await _writeNotes(notes);
  }

  Future<void> delete(String id) async {
    final notes = await load();
    notes.removeWhere((note) => note.id == id);
    await _writeNotes(notes);
  }
}
