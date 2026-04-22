import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/ambience/presentation/ambience_details_screen.dart';
import '../../features/ambience/presentation/ambience_library_screen.dart';
import '../../features/journal/presentation/journal_entry_detail_screen.dart';
import '../../features/journal/presentation/journal_history_screen.dart';
import '../../features/journal/presentation/reflection_screen.dart';
import '../../features/player/presentation/session_player_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const AmbienceLibraryScreen(),
      ),
      GoRoute(
        path: '/details/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return AmbienceDetailsScreen(id: id);
        },
      ),
      GoRoute(
        path: '/session',
        builder: (context, state) => const SessionPlayerScreen(),
      ),
      GoRoute(
        path: '/reflection',
        builder: (context, state) {
          final title = state.extra as String? ?? 'Session';
          return ReflectionScreen(ambienceTitle: title);
        },
      ),
      GoRoute(
        path: '/journal',
        builder: (context, state) => const JournalHistoryScreen(),
      ),
      GoRoute(
        path: '/journal/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return JournalEntryDetailScreen(id: id);
        },
      ),
    ],
  );
});
