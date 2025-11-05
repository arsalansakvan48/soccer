import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'match_model.g.dart';

@JsonSerializable()
class MatchModel extends Equatable {
  final String? id;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'home_team')
  final Team? homeTeam;
  @JsonKey(name: 'away_team')
  final Team? awayTeam;
  @JsonKey(name: 'kick_off_time')
  final DateTime? kickOffTime;
  @JsonKey(name: 'score')
  final Score? score;
  @JsonKey(name: 'league_name')
  final String? leagueName;
  @JsonKey(name: 'league_logo')
  final String? leagueLogo;

  const MatchModel({
    this.id,
    this.status,
    this.homeTeam,
    this.awayTeam,
    this.kickOffTime,
    this.score,
    this.leagueName,
    this.leagueLogo,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) =>
      _$MatchModelFromJson(json);

  Map<String, dynamic> toJson() => _$MatchModelToJson(this);

  @override
  List<Object?> get props => [
    id,
    status,
    homeTeam,
    awayTeam,
    kickOffTime,
    score,
    leagueName,
    leagueLogo,
  ];
}

@JsonSerializable()
class Team extends Equatable {
  final String? id;
  final String? name;
  @JsonKey(name: 'short_name')
  final String? shortName;
  final String? logo;
  final String? shirt;
  final bool? is_default_shirt;

  const Team({
    this.id,
    this.name,
    this.shortName,
    this.logo,
    this.shirt,
    this.is_default_shirt,
  });

  factory Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);

  Map<String, dynamic> toJson() => _$TeamToJson(this);

  @override
  List<Object?> get props => [id, name, shortName, logo, shirt];

  void operator [](MatchModel other) {}
}

@JsonSerializable()
class Score extends Equatable {
  final int? home;
  final int? away;
  @JsonKey(name: 'home_half_time')
  final int? homeHalfTime;
  @JsonKey(name: 'away_half_time')
  final int? awayHalfTime;
  @JsonKey(name: 'home_red_cards')
  final int? homeRedCards;
  @JsonKey(name: 'away_red_cards')
  final int? awayRedCards;
  @JsonKey(name: 'home_yellow_cards')
  final int? homeYellowCards;
  @JsonKey(name: 'away_yellow_cards')
  final int? awayYellowCards;
  @JsonKey(name: 'home_corners')
  final int? homeCorners;
  @JsonKey(name: 'away_corners')
  final int? awayCorners;
  @JsonKey(name: 'home_overtime')
  final int? homeOvertime;
  @JsonKey(name: 'away_overtime')
  final int? awayOvertime;
  @JsonKey(name: 'home_penalties')
  final int? homePenalties;
  @JsonKey(name: 'away_penalties')
  final int? awayPenalties;

  const Score({
    this.home,
    this.away,
    this.homeHalfTime,
    this.awayHalfTime,
    this.homeRedCards,
    this.awayRedCards,
    this.homeYellowCards,
    this.awayYellowCards,
    this.homeCorners,
    this.awayCorners,
    this.homeOvertime,
    this.awayOvertime,
    this.homePenalties,
    this.awayPenalties,
  });

  factory Score.fromJson(Map<String, dynamic> json) => _$ScoreFromJson(json);

  Map<String, dynamic> toJson() => _$ScoreToJson(this);

  @override
  List<Object?> get props => [
    home,
    away,
    homeHalfTime,
    awayHalfTime,
    homeRedCards,
    awayRedCards,
    homeYellowCards,
    awayYellowCards,
    homeCorners,
    awayCorners,
    homeOvertime,
    awayOvertime,
    homePenalties,
    awayPenalties,
  ];
}
