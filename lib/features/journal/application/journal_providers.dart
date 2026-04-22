import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/journal_entry_model.dart';
import '../../../shared/providers/app_providers.dart';

final journalEntriesProvider =
    FutureProvider<List<JournalEntryModel>>((ref) async {
  return ref.watch(journalRepositoryProvider).getAllEntries();
});

final journalEntryProvider =
    FutureProvider.family<JournalEntryModel?, String>((ref, id) async {
  return ref.watch(journalRepositoryProvider).getEntryById(id);
});
