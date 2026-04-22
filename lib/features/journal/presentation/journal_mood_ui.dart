const journalMoodOptions = <String>[
  'Calm',
  'Grounded',
  'Energized',
  'Sleepy',
];

String journalMoodLabel(String mood) {
  if (mood.trim().isEmpty) return 'Calm';
  final normalized = mood.toLowerCase();
  for (final option in journalMoodOptions) {
    if (option.toLowerCase() == normalized) return option;
  }
  return mood;
}
