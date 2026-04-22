import 'package:flutter/foundation.dart';

import '../../../data/models/ambience_model.dart';

@immutable
class SessionViewState {
  const SessionViewState({
    this.ambience,
    this.elapsed = Duration.zero,
    this.total = Duration.zero,
    this.isPlaying = false,
    this.isCompleted = false,
    this.reflectionAmbienceTitle,
  });

  final AmbienceModel? ambience;
  final Duration elapsed;
  final Duration total;
  final bool isPlaying;
  /// One-shot flag for global listener to navigate to reflection.
  final bool isCompleted;
  /// Title to pass to reflection (ambience may be cleared after end).
  final String? reflectionAmbienceTitle;

  bool get hasMiniPlayerContext =>
      ambience != null && elapsed < total && !isCompleted;

  SessionViewState copyWith({
    AmbienceModel? ambience,
    Duration? elapsed,
    Duration? total,
    bool? isPlaying,
    bool? isCompleted,
    String? reflectionAmbienceTitle,
    bool clearAmbience = false,
  }) {
    return SessionViewState(
      ambience: clearAmbience ? null : (ambience ?? this.ambience),
      elapsed: elapsed ?? this.elapsed,
      total: total ?? this.total,
      isPlaying: isPlaying ?? this.isPlaying,
      isCompleted: isCompleted ?? this.isCompleted,
      reflectionAmbienceTitle:
          reflectionAmbienceTitle ?? this.reflectionAmbienceTitle,
    );
  }

  static const idle = SessionViewState();
}
