import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

part 'journal_entry_model.g.dart';

@immutable
@HiveType(typeId: 0)
class JournalEntryModel {
  const JournalEntryModel({
    required this.id,
    required this.ambienceTitle,
    required this.mood,
    required this.text,
    required this.createdAt,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String ambienceTitle;

  @HiveField(2)
  final String mood;

  @HiveField(3)
  final String text;

  @HiveField(4)
  final DateTime createdAt;

  String get previewLine {
    final t = text.trim();
    if (t.isEmpty) return '—';
    final line = t.split(RegExp(r'\r?\n')).first;
    return line.length > 120 ? '${line.substring(0, 117)}…' : line;
  }

  factory JournalEntryModel.fromJson(Map<String, dynamic> json) {
    return JournalEntryModel(
      id: json['id'] as String,
      ambienceTitle: json['ambienceTitle'] as String,
      mood: json['mood'] as String,
      text: json['text'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'ambienceTitle': ambienceTitle,
        'mood': mood,
        'text': text,
        'createdAt': createdAt.toIso8601String(),
      };
}
