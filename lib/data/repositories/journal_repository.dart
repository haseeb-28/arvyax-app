import '../datasources/journal_hive_datasource.dart';
import '../models/journal_entry_model.dart';

class JournalRepository {
  JournalRepository(this._ds);

  final JournalHiveDatasource _ds;

  Future<void> addEntry(JournalEntryModel entry) => _ds.save(entry);

  Future<List<JournalEntryModel>> getAllEntries() => _ds.getAll();

  Future<JournalEntryModel?> getEntryById(String id) => _ds.getById(id);
}
