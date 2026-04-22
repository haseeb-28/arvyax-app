import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SensoryChips extends StatelessWidget {
  const SensoryChips({super.key, required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: labels
          .map(
            (l) => Chip(
              label: Text(l),
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              backgroundColor: Colors.white.withValues(alpha: 0.65),
              side: BorderSide(color: AppTheme.ink.withValues(alpha: 0.06)),
            ),
          )
          .toList(),
    );
  }
}
