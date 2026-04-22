import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

part 'session_state_model.g.dart';

@immutable
@HiveType(typeId: 1)
class SessionStateModel {
  const SessionStateModel({
    required this.ambienceTitle,
    required this.audioPath,
    required this.duration,
    required this.currentPosition,
    required this.isPlaying,
  });

  @HiveField(0)
  final String ambienceTitle;

  @HiveField(1)
  final String audioPath;

  /// Total session duration in seconds.
  @HiveField(2)
  final int duration;

  /// Current timer position in seconds.
  @HiveField(3)
  final int currentPosition;

  @HiveField(4)
  final bool isPlaying;
}
