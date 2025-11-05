import 'package:equatable/equatable.dart';
import 'package:tornet/models/live_score/live_score_event.dart';

abstract class LiveMatchesState extends Equatable {
  const LiveMatchesState();

  @override
  List<Object?> get props => [];
}

class LiveMatchesInitial extends LiveMatchesState {
  const LiveMatchesInitial();
}

class LiveMatchesConnecting extends LiveMatchesState {
  const LiveMatchesConnecting();
}

class LiveMatchesConnected extends LiveMatchesState {
  const LiveMatchesConnected();
}

class LiveMatchesDisconnected extends LiveMatchesState {
  const LiveMatchesDisconnected();
}

class LiveScoreUpdated extends LiveMatchesState {
  final LiveScoreEvent liveScoreEvent;

  const LiveScoreUpdated(this.liveScoreEvent);

  @override
  List<Object?> get props => [liveScoreEvent];
}

class LiveMatchesError extends LiveMatchesState {
  final String message;

  const LiveMatchesError(this.message);

  @override
  List<Object?> get props => [message];
}

