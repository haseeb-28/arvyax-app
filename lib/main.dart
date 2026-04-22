import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'data/datasources/journal_hive_datasource.dart';
import 'data/datasources/session_hive_datasource.dart';
import 'data/models/journal_entry_model.dart';
import 'data/models/session_state_model.dart';
import 'shared/providers/app_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(JournalEntryModelAdapter());
  Hive.registerAdapter(SessionStateModelAdapter());
  final journalDs = await JournalHiveDatasource.open();
  final sessionDs = await SessionHiveDatasource.open();

  runApp(
    ProviderScope(
      overrides: [
        journalHiveDatasourceProvider.overrideWithValue(journalDs),
        sessionHiveDatasourceProvider.overrideWithValue(sessionDs),
      ],
      child: const ArvyaXApp(),
    ),
  );
}
