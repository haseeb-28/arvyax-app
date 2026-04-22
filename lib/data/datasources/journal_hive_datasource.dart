import 'package:hive_flutter/hive_flutter.dart';

import '../models/journal_entry_model.dart';

class JournalHiveDatasource {
  JournalHiveDatasource(this._box);

  final Box<JournalEntryModel> _box;

  static const boxName = 'journalBox';

  static Future<JournalHiveDatasource> open() async {
    final box = await Hive.openBox<JournalEntryModel>(boxName);
    return JournalHiveDatasource(box);
  }

  Future<List<JournalEntryModel>> getAll() async {
    final out = _box.values.toList(growable: false);
    out.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return out;
  }

  Future<JournalEntryModel?> getById(String id) async {
    return _box.get(id);
  }

  Future<void> save(JournalEntryModel entry) async {
    await _box.put(entry.id, entry);
  }
}
