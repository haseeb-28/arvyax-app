import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Subtle breathing gradient — calm motion without distraction.
class BreathingGradientBackground extends StatefulWidget {
  const BreathingGradientBackground({super.key, required this.child});

  final Widget child;

  @override
  State<BreathingGradientBackground> createState() =>
      _BreathingGradientBackgroundState();
}

class _BreathingGradientBackgroundState extends State<BreathingGradientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 7))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = (math.sin(_c.value * math.pi * 2) + 1) / 2;
        final a = Color.lerp(
          const Color(0xFFE8F0EC),
          const Color(0xFFD4E3DC),
          t,
        )!;
        final b = Color.lerp(
          const Color(0xFFE5E8F2),
          const Color(0xFFD8DEEA),
          1 - t,
        )!;
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [a, b],
            ),
          ),
          child: widget.child,
        );
      },
    );
  }
}
