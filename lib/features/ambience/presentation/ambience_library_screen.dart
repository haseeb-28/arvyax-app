import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/models/ambience_model.dart';
import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/mini_player_bar.dart';
import '../../../shared/widgets/network_ambience_image.dart';
import '../../../shared/widgets/sensory_chips.dart';
import '../application/ambience_providers.dart';

class AmbienceLibraryScreen extends ConsumerStatefulWidget {
  const AmbienceLibraryScreen({super.key});

  @override
  ConsumerState<AmbienceLibraryScreen> createState() =>
      _AmbienceLibraryScreenState();
}

class _AmbienceLibraryScreenState extends ConsumerState<AmbienceLibraryScreen> {
  final _search = TextEditingController();
  String? _tagFilter;

  static const _tags = ['Focus', 'Calm', 'Sleep', 'Reset'];

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<AmbienceModel> _applyFilters(List<AmbienceModel> all) {
    final q = _search.text.trim().toLowerCase();
    return all.where((a) {
      final tagOk = _tagFilter == null || a.tag == _tagFilter;
      if (!tagOk) return false;
      if (q.isEmpty) return true;
      final inTitle = a.title.toLowerCase().contains(q);
      final inDesc = a.description.toLowerCase().contains(q);
      final inRecipe = a.sensoryRecipe.any((s) => s.toLowerCase().contains(q));
      return inTitle || inDesc || inRecipe;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _search.clear();
      _tagFilter = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(ambiencesProvider);
    final location = GoRouterState.of(context).uri.path;
    final showMini = location == '/' || location.startsWith('/details');

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'ArvyaX',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.5,
                          ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.push('/journal'),
                    child: const Text('Journal'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: TextField(
                controller: _search,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search ambiences',
                  prefixIcon: const Icon(Icons.search, size: 22),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: const Text('All'),
                      selected: _tagFilter == null,
                      onSelected: (_) => setState(() => _tagFilter = null),
                    ),
                  ),
                  ..._tags.map(
                    (t) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(t),
                        selected: _tagFilter == t,
                        onSelected: (_) => setState(() => _tagFilter = t),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: async.when(
                data: (all) {
                  final filtered = _applyFilters(all);
                  if (filtered.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'No ambiences found',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 16),
                            FilledButton(
                              onPressed: _clearFilters,
                              child: const Text('Clear Filters'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final w = constraints.maxWidth;
                      final cross = w >= 600 ? 3 : 2;
                      return GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cross,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          childAspectRatio: 0.62,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (context, i) {
                          final a = filtered[i];
                          return _AmbienceTile(
                            ambience: a,
                            onTap: () => context.push('/details/${a.id}'),
                          );
                        },
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'Could not load ambiences.\n$e',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
            MiniPlayerBar(show: showMini),
          ],
        ),
      ),
    );
  }
}

class _AmbienceTile extends StatelessWidget {
  const _AmbienceTile({required this.ambience, required this.onTap});

  final AmbienceModel ambience;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white.withValues(alpha: 0.55),
            border: Border.all(color: AppTheme.ink.withValues(alpha: 0.06)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Hero(
                    tag: 'ambience-hero-${ambience.id}',
                    child: NetworkAmbienceImage(
                      url: ambience.thumbnailUrl,
                      assetPath: ambience.image,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          ambience.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${ambience.tag} · ${ambience.durationMinutes} min',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppTheme.inkMuted,
                              ),
                        ),
                        const SizedBox(height: 6),
                        SensoryChips(labels: ambience.sensoryRecipe.take(2).toList()),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
