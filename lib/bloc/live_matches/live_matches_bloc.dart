import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tornet/bloc/live_matches/live_matches_event.dart';
import 'package:tornet/bloc/live_matches/live_matches_state.dart';
import 'package:tornet/models/live_score/live_score_event.dart';
import 'package:tornet/services/websocket/websocket_service.dart';

class LiveMatchesBloc extends Bloc<LiveMatchesEvent, LiveMatchesState> {
  final WebSocketService _webSocketService;
  StreamSubscription<LiveScoreEvent>? _subscription;

  LiveMatchesBloc(this._webSocketService) : super(const LiveMatchesInitial()) {
    on<ConnectToLiveMatches>(_onConnectToLiveMatches);
    on<DisconnectFromLiveMatches>(_onDisconnectFromLiveMatches);
    on<LiveScoreReceived>(_onLiveScoreReceived);
  }

  Future<void> _onConnectToLiveMatches(
    ConnectToLiveMatches event,
    Emitter<LiveMatchesState> emit,
  ) async {
    emit(const LiveMatchesConnecting());

    try {
      await _webSocketService.connect();

      _subscription = _webSocketService.eventStream?.listen(
        (liveScoreEvent) {
          add(LiveScoreReceived(liveScoreEvent));
        },
        onError: (error) {
          emit(LiveMatchesError(error.toString()));
        },
      );

      emit(const LiveMatchesConnected());
    } catch (e) {
      emit(LiveMatchesError(e.toString()));
    }
  }

  Future<void> _onDisconnectFromLiveMatches(
    DisconnectFromLiveMatches event,
    Emitter<LiveMatchesState> emit,
  ) async {
    await _subscription?.cancel();
    _webSocketService.disconnect();
    emit(const LiveMatchesDisconnected());
  }

  void _onLiveScoreReceived(
    LiveScoreReceived event,
    Emitter<LiveMatchesState> emit,
  ) {
    if (event.liveScoreData is LiveScoreEvent) {
      emit(LiveScoreUpdated(event.liveScoreData));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    _webSocketService.disconnect();
    return super.close();
  }
}

