import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/player/application/session_notifier.dart';
import '../theme/app_theme.dart';

class MiniPlayerBar extends ConsumerWidget {
  const MiniPlayerBar({super.key, required this.show});

  final bool show;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionNotifierProvider);
    if (!show || !session.hasMiniPlayerContext) {
      return const SizedBox.shrink();
    }
    final a = session.ambience!;
    final progress = session.total.inMilliseconds == 0
        ? 0.0
        : session.elapsed.inMilliseconds / session.total.inMilliseconds;

    return SafeArea(
      minimum: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
      child: Material(
        elevation: 10,
        shadowColor: Colors.black.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withValues(alpha: 0.92),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => context.push('/session'),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        a.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.ink,
                            ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => ref
                          .read(sessionNotifierProvider.notifier)
                          .togglePlayPause(),
                      icon: Icon(
                        session.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                        color: AppTheme.accent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: progress.clamp(0.0, 1.0),
                    minHeight: 3,
                    backgroundColor: AppTheme.mist,
                    color: AppTheme.accentSoft,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
