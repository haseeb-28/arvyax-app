import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/ambience_model.dart';
import '../../../shared/providers/app_providers.dart';

final ambiencesProvider = FutureProvider<List<AmbienceModel>>((ref) async {
  return ref.watch(ambienceRepositoryProvider).getAmbiences();
});

final ambienceByIdProvider =
    FutureProvider.family<AmbienceModel?, String>((ref, id) async {
  return ref.watch(ambienceRepositoryProvider).getById(id);
});
