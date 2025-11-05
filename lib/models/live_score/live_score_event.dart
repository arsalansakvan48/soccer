import 'package:equatable/equatable.dart';

class LiveScoreEvent extends Equatable {
  final String matchId;
  final int status;
  final TeamLiveScore homeTeam;
  final TeamLiveScore awayTeam;
  final int kickOffTimestamp;
  final int? reserved;

  const LiveScoreEvent({
    required this.matchId,
    required this.status,
    required this.homeTeam,
    required this.awayTeam,
    required this.kickOffTimestamp,
    this.reserved,
  });

  factory LiveScoreEvent.fromList(List<dynamic> data) {
    if (data.length < 5) {
      throw ArgumentError('Invalid live score event data');
    }

    return LiveScoreEvent(
      matchId: data[0] as String,
      status: data[1] as int,
      homeTeam: TeamLiveScore.fromList(data[2] as List<dynamic>),
      awayTeam: TeamLiveScore.fromList(data[3] as List<dynamic>),
      kickOffTimestamp: data[4] as int,
      reserved: data.length > 5 ? data[5] as int? : null,
    );
  }

  @override
  List<Object?> get props => [
        matchId,
        status,
        homeTeam,
        awayTeam,
        kickOffTimestamp,
        reserved,
      ];
}

class TeamLiveScore extends Equatable {
  final int score; // Regular time score
  final int halfTimeScore;
  final int redCards;
  final int yellowCards;
  final int corners; // -1 = no data
  final int overtimeScore; // 120 min
  final int penaltyScore;

  const TeamLiveScore({
    required this.score,
    required this.halfTimeScore,
    required this.redCards,
    required this.yellowCards,
    required this.corners,
    required this.overtimeScore,
    required this.penaltyScore,
  });

  factory TeamLiveScore.fromList(List<dynamic> data) {
    if (data.length < 7) {
      throw ArgumentError('Invalid team live score data');
    }

    return TeamLiveScore(
      score: data[0] as int? ?? 0,
      halfTimeScore: data[1] as int? ?? 0,
      redCards: data[2] as int? ?? 0,
      yellowCards: data[3] as int? ?? 0,
      corners: data[4] as int? ?? -1,
      overtimeScore: data[5] as int? ?? 0,
      penaltyScore: data[6] as int? ?? 0,
    );
  }

  @override
  List<Object?> get props => [
        score,
        halfTimeScore,
        redCards,
        yellowCards,
        corners,
        overtimeScore,
        penaltyScore,
      ];
}

