import '../datasources/session_hive_datasource.dart';
import '../models/session_state_model.dart';

class SessionRepository {
  SessionRepository(this._ds);

  final SessionHiveDatasource _ds;

  Future<void> saveSession(SessionStateModel session) => _ds.saveSession(session);

  Future<SessionStateModel?> getSession() => _ds.getSession();

  Future<void> clearSession() => _ds.clearSession();
}
