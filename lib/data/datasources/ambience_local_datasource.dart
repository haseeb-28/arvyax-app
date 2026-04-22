import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/ambience_model.dart';

class AmbienceLocalDatasource {
  static const _assetPath = 'assets/data/ambiences.json';

  Future<List<AmbienceModel>> loadAmbiences() async {
    final raw = await rootBundle.loadString(_assetPath);
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => AmbienceModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }
}
