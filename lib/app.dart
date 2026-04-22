import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'shared/routing/app_router.dart';
import 'shared/theme/app_theme.dart';
import 'shared/widgets/app_lifecycle_session_observer.dart';

class ArvyaXApp extends ConsumerWidget {
  const ArvyaXApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    return MaterialApp.router(
      theme: AppTheme.light(),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return AppLifecycleSessionObserver(
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
