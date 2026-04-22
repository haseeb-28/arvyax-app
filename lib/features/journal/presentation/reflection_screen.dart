import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../data/models/journal_entry_model.dart';
import '../../../shared/providers/app_providers.dart';
import '../../../shared/theme/app_theme.dart';
import '../../player/application/session_notifier.dart';
import '../application/journal_providers.dart';
import 'journal_mood_ui.dart';

class ReflectionScreen extends ConsumerStatefulWidget {
  const ReflectionScreen({super.key, required this.ambienceTitle});

  final String ambienceTitle;

  @override
  ConsumerState<ReflectionScreen> createState() => _ReflectionScreenState();
}

class _ReflectionScreenState extends ConsumerState<ReflectionScreen> {
  final _text = TextEditingController();
  String _mood = 'Calm';
  bool _ack = false;
  bool _saving = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_ack) {
      _ack = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(sessionNotifierProvider.notifier).acknowledgeCompletionNavigation();
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'What is gently present with you right now?',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.35,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.ambienceTitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.inkMuted,
                    ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _text,
                minLines: 5,
                maxLines: 12,
                textInputAction: TextInputAction.newline,
                decoration: const InputDecoration(
                  hintText: 'Write freely…',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Mood',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: journalMoodOptions.map((m) {
                    final selected = _mood == m;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(m),
                        selected: selected,
                        onSelected: (_) => setState(() => _mood = m),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: _saving
                    ? null
                    : () async {
                        setState(() => _saving = true);
                        final entry = JournalEntryModel(
                          id: const Uuid().v4(),
                          ambienceTitle: widget.ambienceTitle,
                          mood: _mood,
                          text: _text.text,
                          createdAt: DateTime.now(),
                        );
                        await ref.read(journalRepositoryProvider).addEntry(entry);
                        ref.invalidate(journalEntriesProvider);
                        if (context.mounted) {
                          context.go('/journal');
                        }
                      },
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
