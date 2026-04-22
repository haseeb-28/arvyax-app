import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/theme/app_theme.dart';
import '../../../shared/utils/duration_format.dart';
import '../application/session_notifier.dart';
import 'breathing_gradient_background.dart';

class SessionPlayerScreen extends ConsumerStatefulWidget {
  const SessionPlayerScreen({super.key});

  @override
  ConsumerState<SessionPlayerScreen> createState() => _SessionPlayerScreenState();
}

class _SessionPlayerScreenState extends ConsumerState<SessionPlayerScreen> {
  @override
  void initState() {
    super.initState();
    ref.listenManual(sessionNotifierProvider, (prev, next) {
      if (next.isCompleted && prev?.isCompleted != true) {
        final title = next.reflectionAmbienceTitle ?? 'Session';
        context.replace('/reflection', extra: title);
      }
    });
  }

  Future<void> _confirmEnd(BuildContext context, WidgetRef ref) async {
    final end = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('End Session?'),
        content: const Text('You can still reflect afterward.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('End'),
          ),
        ],
      ),
    );
    if (end == true && context.mounted) {
      debugPrint('[SessionPlayer] confirmEndSession called');
      await ref.read(sessionNotifierProvider.notifier).confirmEndSession();
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(sessionNotifierProvider);
    final ambience = s.ambience;

    if (ambience == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final totalMs = s.total.inMilliseconds;
    // ignore: unused_local_variable
    final frac = totalMs == 0 ? 0.0 : (s.elapsed.inMilliseconds / totalMs).clamp(0.0, 1.0);

    return BreathingGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 28),
            onPressed: () => context.pop(),
          ),
          title: const Text('Session'),
          actions: [
            TextButton(
              onPressed: () => _confirmEnd(context, ref),
              child: const Text('End'),
            ),
          ],
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight - 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 8),
                      Text(
                        ambience.title,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        ambience.tag,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.inkMuted,
                            ),
                      ),
                      const SizedBox(height: 36),
                      IconButton.filled(
                        iconSize: 56,
                        style: IconButton.styleFrom(
                          backgroundColor: AppTheme.accent.withValues(alpha: 0.18),
                          foregroundColor: AppTheme.accent,
                          padding: const EdgeInsets.all(20),
                        ),
                        onPressed: () =>
                            ref.read(sessionNotifierProvider.notifier).togglePlayPause(),
                        icon: Icon(s.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded),
                      ),
                      const SizedBox(height: 28),
                      Consumer(
                        builder: (context, ref, _) {
                          final s = ref.watch(sessionNotifierProvider);
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    formatDurationMmSs(s.elapsed),
                                    style: Theme.of(context).textTheme.labelLarge,
                                  ),
                                  Text(
                                    formatDurationMmSs(s.total),
                                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                          color: AppTheme.inkMuted,
                                        ),
                                  ),
                                ],
                              ),
                              Slider(
                                value: s.elapsed.inMilliseconds.toDouble(),
                                max: s.total.inMilliseconds > 0 ? s.total.inMilliseconds.toDouble() : 1.0,
                                onChanged: (val) {
                                  if (s.total.inMilliseconds > 0) {
                                    ref.read(sessionNotifierProvider.notifier).seekSessionToFraction(val / s.total.inMilliseconds.toDouble());
                                  }
                                },
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Audio loops for immersion; the session timer follows your chosen length.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.inkMuted,
                            ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
