import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/player/application/session_notifier.dart';

/// Bonus: app lifecycle — pause/resume session timer & audio coherently.
class AppLifecycleSessionObserver extends ConsumerStatefulWidget {
  const AppLifecycleSessionObserver({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppLifecycleSessionObserver> createState() =>
      _AppLifecycleSessionObserverState();
}

class _AppLifecycleSessionObserverState
    extends ConsumerState<AppLifecycleSessionObserver>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ref.read(sessionNotifierProvider.notifier).onAppLifecycleChanged(state);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
