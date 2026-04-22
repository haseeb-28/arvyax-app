import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

import '../../../data/models/ambience_model.dart';
import '../../../data/models/session_state_model.dart';
import '../../../shared/providers/app_providers.dart';
import 'session_view_state.dart';

final sessionNotifierProvider =
    StateNotifierProvider<SessionNotifier, SessionViewState>((ref) {
  return SessionNotifier(ref);
});

class SessionNotifier extends StateNotifier<SessionViewState> {
  SessionNotifier(this.ref) : super(SessionViewState.idle) {
    Future.microtask(_restoreFromStorage);
  }

  final Ref ref;

  AudioPlayer? _player;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<PlayerState>? _playerStateSub;
  bool _frozenByLifecycle = false;
  DateTime? _lastPersistAt;

  @override
  void dispose() {
    _positionSub?.cancel();
    _playerStateSub?.cancel();
    _player?.dispose();
    _player = null;
    super.dispose();
  }

  Future<void> _restoreFromStorage() async {
    try {
      final persisted = await ref.read(sessionRepositoryProvider).getSession();
      if (persisted == null) return;

      final restoredAmbience = await ref
          .read(ambienceRepositoryProvider)
          .getByTitle(persisted.ambienceTitle);
      final ambience = restoredAmbience ??
          AmbienceModel(
            id: 'restored_session',
            title: persisted.ambienceTitle,
            tag: 'Restored',
            durationMinutes: (persisted.duration / 60).ceil(),
            thumbnailUrl: '',
            image: null,
            description: 'Restored from local session state.',
            sensoryRecipe: const <String>['Breeze'],
            audioAssetPath: persisted.audioPath,
          );

      final total = Duration(seconds: persisted.duration);
      final elapsed = Duration(seconds: persisted.currentPosition);
      if (elapsed >= total) {
        await ref.read(sessionRepositoryProvider).clearSession();
        return;
      }

      state = SessionViewState(
        ambience: ambience,
        elapsed: elapsed,
        total: total,
        isPlaying: persisted.isPlaying,
      );

      await _ensurePlayer();
      if (persisted.isPlaying) {
        await _player?.play();
      }
    } catch (_) {}
  }

  Future<void> startSession(AmbienceModel ambience) async {
    debugPrint('[SessionNotifier] startSession BEGIN: ${ambience.title}');
    _positionSub?.cancel();
    _playerStateSub?.cancel();
    await _player?.dispose();
    _player = null;

    final total = ambience.sessionDuration;
    state = SessionViewState(
      ambience: ambience,
      elapsed: Duration.zero,
      total: total,
      isPlaying: true,
    );
    debugPrint('[SessionNotifier] State set, creating player');

    try {
      _player = AudioPlayer();
      _initPlayerStreams();
      debugPrint('[SessionNotifier] AUDIO INIT: player created');

      debugPrint('[SessionNotifier] SET ASSET: ${ambience.audioAssetPath}');
      await _player!.setAsset(ambience.audioAssetPath);
      debugPrint('[SessionNotifier] SET LOOP MODE');

      await _player!.setLoopMode(LoopMode.one);
      debugPrint('[SessionNotifier] PLAY CALLED');

      await _player!.play();
      debugPrint('[SessionNotifier] PLAY SUCCESS: audio is playing');

      await _persist();
      debugPrint('[SessionNotifier] session START complete');
    } catch (e, st) {
      debugPrint('[SessionNotifier] AUDIO ERROR: $e');
      debugPrint('[SessionNotifier] AUDIO STACK: $st');
    }
  }

  Future<void> _ensurePlayer() async {
    final a = state.ambience;
    if (a == null) return;
    try {
      if (_player == null) {
        _player = AudioPlayer();
        _initPlayerStreams();
        await _player!.setAsset(a.audioAssetPath);
        await _player!.setLoopMode(LoopMode.one);
      }
    } catch (e) {
      debugPrint('[SessionNotifier] _ensurePlayer ERROR: $e');
    }
  }

  void _initPlayerStreams() {
    if (_player == null) return;
    _positionSub?.cancel();
    _positionSub = _player!.positionStream.listen((position) {
      if (_frozenByLifecycle || state.isCompleted) return;
      
      var next = position;
      if (next >= state.total) {
        next = state.total;
        state = state.copyWith(elapsed: next);
        unawaited(_onSessionReachedEnd());
        return;
      }

      state = state.copyWith(elapsed: next);
      _maybePersist();
    });

    _playerStateSub?.cancel();
    _playerStateSub = _player!.playerStateStream.listen((playerState) {
      if (_frozenByLifecycle || state.isCompleted) return;
      final isPlaying = playerState.playing;
      if (state.isPlaying != isPlaying) {
        state = state.copyWith(isPlaying: isPlaying);
      }
    });
  }

  Future<void> _onSessionReachedEnd() async {
    if (state.isCompleted) return;
    await _player?.pause();
    final title = state.ambience?.title;
    state = SessionViewState(
      ambience: state.ambience,
      elapsed: state.total,
      total: state.total,
      isPlaying: false,
      isCompleted: true,
      reflectionAmbienceTitle: title,
    );
    await ref.read(sessionRepositoryProvider).clearSession();
  }

  Future<void> togglePlayPause() async {
    if (state.ambience == null || state.elapsed >= state.total) return;
    await _ensurePlayer();
    final next = !state.isPlaying;
    if (next) {
      state = state.copyWith(isPlaying: true);
      await _player?.play();
    } else {
      state = state.copyWith(isPlaying: false);
      await _player?.pause();
    }
    await _persist();
  }

  Future<void> seekSessionToFraction(double fraction) async {
    if (state.ambience == null) return;
    final f = fraction.clamp(0.0, 1.0);
    final ms = (state.total.inMilliseconds * f).round();
    final next = Duration(milliseconds: ms);
    
    await _ensurePlayer();
    await _player?.seek(next);

    state = state.copyWith(elapsed: next);
    if (next >= state.total) {
      await _onSessionReachedEnd();
    } else {
      await _persist();
    }
  }

  Future<void> confirmEndSession() async {
    if (state.isCompleted) return;
    final title = state.ambience?.title;
    await _player?.pause();
    await _player?.dispose();
    _player = null;

    state = SessionViewState(
      ambience: state.ambience,
      elapsed: state.elapsed,
      total: state.total,
      isPlaying: false,
      isCompleted: true,
      reflectionAmbienceTitle: title,
    );
    await ref.read(sessionRepositoryProvider).clearSession();
  }

  void acknowledgeCompletionNavigation() {
    state = SessionViewState.idle;
  }

  Future<void> _persist() async {
    final a = state.ambience;
    if (a == null || state.elapsed >= state.total) return;
    final now = DateTime.now();
    if (_lastPersistAt != null &&
        now.difference(_lastPersistAt!) < const Duration(milliseconds: 800)) {
      return;
    }
    _lastPersistAt = now;

    await ref.read(sessionRepositoryProvider).saveSession(
      SessionStateModel(
        ambienceTitle: a.title,
        audioPath: a.audioAssetPath,
        duration: state.total.inSeconds,
        currentPosition: state.elapsed.inSeconds,
        isPlaying: state.isPlaying,
      ),
    );
  }

  void _maybePersist() {
    final now = DateTime.now();
    if (_lastPersistAt != null &&
        now.difference(_lastPersistAt!) < const Duration(seconds: 1)) {
      return;
    }
    unawaited(_persist());
  }

  void onAppLifecycleChanged(AppLifecycleState lifecycle) {
    if (state.ambience == null || state.isCompleted) return;
    if (state.elapsed >= state.total) return;

    switch (lifecycle) {
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        _freeze();
        break;
      case AppLifecycleState.resumed:
        _unfreeze();
        break;
      case AppLifecycleState.inactive:
        break;
    }
  }

  void _freeze() {
    if (_frozenByLifecycle) return;
    _frozenByLifecycle = true;
    unawaited(_player?.pause());
  }

  void _unfreeze() {
    if (!_frozenByLifecycle) return;
    _frozenByLifecycle = false;
    if (state.isPlaying && state.elapsed < state.total) {
      unawaited(_player?.play());
    }
  }
}
