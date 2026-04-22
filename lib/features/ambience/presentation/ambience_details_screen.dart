import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/mini_player_bar.dart';
import '../../../shared/widgets/network_ambience_image.dart';
import '../../../shared/widgets/sensory_chips.dart';
import '../../player/application/session_notifier.dart';
import '../application/ambience_providers.dart';

class AmbienceDetailsScreen extends ConsumerWidget {
  const AmbienceDetailsScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(ambienceByIdProvider(id));
    final location = GoRouterState.of(context).uri.path;
    final showMini = location == '/' || location.startsWith('/details');

    return Scaffold(
      body: async.when(
        data: (a) {
          if (a == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Ambience not found.'),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => context.go('/'),
                      child: const Text('Back to library'),
                    ),
                  ],
                ),
              ),
            );
          }
          return Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverAppBar(
                      expandedHeight: 280,
                      pinned: true,
                      stretch: true,
                      backgroundColor: AppTheme.sand,
                      leading: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded),
                        onPressed: () => context.pop(),
                      ),
                      flexibleSpace: FlexibleSpaceBar(
                        stretchModes: const [
                          StretchMode.zoomBackground,
                          StretchMode.blurBackground,
                        ],
                        background: Hero(
                          tag: 'ambience-hero-${a.id}',
                          child: NetworkAmbienceImage(
                            url: a.thumbnailUrl,
                            assetPath: a.image,
                            borderRadius: BorderRadius.zero,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          Text(
                            a.title,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${a.tag} · ${a.durationMinutes} min',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppTheme.inkMuted,
                                ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            a.description,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  height: 1.45,
                                  color: AppTheme.ink.withValues(alpha: 0.92),
                                ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Sensory recipe',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(height: 10),
                          SensoryChips(labels: a.sensoryRecipe),
                          const SizedBox(height: 100),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      debugPrint('[AmbienceDetails] Start button pressed for: ${a.title}');
                      await ref.read(sessionNotifierProvider.notifier).startSession(a);
                      debugPrint('[AmbienceDetails] startSession completed');
                      if (context.mounted) {
                        context.push('/session');
                      }
                    },
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text('Start Session'),
                  ),
                ),
              ),
              MiniPlayerBar(show: showMini),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
