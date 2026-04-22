import 'package:hive_flutter/hive_flutter.dart';

import '../models/session_state_model.dart';

class SessionHiveDatasource {
  SessionHiveDatasource(this._box);

  final Box<SessionStateModel> _box;

  static const boxName = 'sessionBox';
  static const _activeSessionKey = 'active_session';

  static Future<SessionHiveDatasource> open() async {
    final box = await Hive.openBox<SessionStateModel>(boxName);
    return SessionHiveDatasource(box);
  }

  Future<void> saveSession(SessionStateModel session) async {
    await _box.put(_activeSessionKey, session);
  }

  Future<SessionStateModel?> getSession() async {
    return _box.get(_activeSessionKey);
  }

  Future<void> clearSession() async {
    await _box.delete(_activeSessionKey);
  }
}
