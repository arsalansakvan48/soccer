import 'package:equatable/equatable.dart';

abstract class LiveMatchesEvent extends Equatable {
  const LiveMatchesEvent();

  @override
  List<Object?> get props => [];
}

class ConnectToLiveMatches extends LiveMatchesEvent {
  const ConnectToLiveMatches();
}

class DisconnectFromLiveMatches extends LiveMatchesEvent {
  const DisconnectFromLiveMatches();
}

class LiveScoreReceived extends LiveMatchesEvent {
  final dynamic liveScoreData;

  const LiveScoreReceived(this.liveScoreData);

  @override
  List<Object?> get props => [liveScoreData];
}

