import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'note.dart';

class NotesRepository {
  static const String _fileName = 'notes.json';

  Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<List<Note>> load() async {
    try {
      final file = await _getFile();
      if (!await file.exists()) {
        return [];
      }
      final content = await file.readAsString();
      if (content.trim().isEmpty) return [];
      return Note.decodeList(content);
    } on FormatException {
      throw Exception('Пошкоджений JSON у файлі нотаток');
    } catch (e) {
      if (e is Exception && e.toString().contains('Пошкоджений')) rethrow;
      return [];
    }
  }

  Future<void> save(Note note) async {
    final notes = await load();
    final index = notes.indexWhere((n) => n.id == note.id);
    if (index >= 0) {
      notes[index] = note;
    } else {
      notes.add(note);
    }
    final file = await _getFile();
    await file.writeAsString(Note.encodeList(notes));
  }

  Future<void> delete(String id) async {
    final notes = await load();
    notes.removeWhere((n) => n.id == id);
    final file = await _getFile();
    await file.writeAsString(Note.encodeList(notes));
  }
}
