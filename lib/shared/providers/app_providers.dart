import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/ambience_local_datasource.dart';
import '../../data/datasources/journal_hive_datasource.dart';
import '../../data/datasources/session_hive_datasource.dart';
import '../../data/repositories/ambience_repository.dart';
import '../../data/repositories/journal_repository.dart';
import '../../data/repositories/session_repository.dart';

final ambienceLocalDatasourceProvider = Provider<AmbienceLocalDatasource>((ref) {
  return AmbienceLocalDatasource();
});

final journalHiveDatasourceProvider = Provider<JournalHiveDatasource>((ref) {
  throw UnimplementedError('Override journalHiveDatasourceProvider after Hive init');
});

final sessionHiveDatasourceProvider = Provider<SessionHiveDatasource>((ref) {
  throw UnimplementedError('Override sessionHiveDatasourceProvider after Hive init');
});

final ambienceRepositoryProvider = Provider<AmbienceRepository>((ref) {
  return AmbienceRepository(ref.watch(ambienceLocalDatasourceProvider));
});

final journalRepositoryProvider = Provider<JournalRepository>((ref) {
  return JournalRepository(ref.watch(journalHiveDatasourceProvider));
});

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return SessionRepository(ref.watch(sessionHiveDatasourceProvider));
});
