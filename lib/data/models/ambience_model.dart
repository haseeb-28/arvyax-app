import 'package:flutter/foundation.dart';

@immutable
class AmbienceModel {
  const AmbienceModel({
    required this.id,
    required this.title,
    required this.tag,
    required this.durationMinutes,
    required this.thumbnailUrl,
    required this.image,
    required this.description,
    required this.sensoryRecipe,
    required this.audioAssetPath,
  });

  final String id;
  final String title;
  final String tag;
  final int durationMinutes;
  final String thumbnailUrl;
  final String? image;
  final String description;
  final List<String> sensoryRecipe;
  final String audioAssetPath;

  Duration get sessionDuration => Duration(minutes: durationMinutes);

  factory AmbienceModel.fromJson(Map<String, dynamic> json) {
    return AmbienceModel(
      id: json['id'] as String,
      title: json['title'] as String,
      tag: json['tag'] as String,
      durationMinutes: json['durationMinutes'] as int,
      thumbnailUrl: json['thumbnailUrl'] as String,
      image: json['image'] as String?,
      description: json['description'] as String,
      sensoryRecipe: (json['sensoryRecipe'] as List<dynamic>).cast<String>(),
      audioAssetPath: json['audioAssetPath'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'tag': tag,
        'durationMinutes': durationMinutes,
        'thumbnailUrl': thumbnailUrl,
        'image': image,
        'description': description,
        'sensoryRecipe': sensoryRecipe,
        'audioAssetPath': audioAssetPath,
      };
}
