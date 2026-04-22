import '../datasources/ambience_local_datasource.dart';
import '../models/ambience_model.dart';

class AmbienceRepository {
  AmbienceRepository(this._local);

  final AmbienceLocalDatasource _local;

  Future<List<AmbienceModel>> getAmbiences() => _local.loadAmbiences();

  Future<AmbienceModel?> getById(String id) async {
    final all = await _local.loadAmbiences();
    try {
      return all.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<AmbienceModel?> getByTitle(String title) async {
    final all = await _local.loadAmbiences();
    try {
      return all.firstWhere((a) => a.title == title);
    } catch (_) {
      return null;
    }
  }
}
