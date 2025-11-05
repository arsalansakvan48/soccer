// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchModel _$MatchModelFromJson(Map<String, dynamic> json) => MatchModel(
  id: json['id'] as String?,
  status: json['status'] as String?,
  homeTeam: json['home_team'] == null
      ? null
      : Team.fromJson(json['home_team'] as Map<String, dynamic>),
  awayTeam: json['away_team'] == null
      ? null
      : Team.fromJson(json['away_team'] as Map<String, dynamic>),
  kickOffTime: json['kick_off_time'] == null
      ? null
      : DateTime.parse(json['kick_off_time'] as String),
  score: json['score'] == null
      ? null
      : Score.fromJson(json['score'] as Map<String, dynamic>),
  leagueName: json['league_name'] as String?,
  leagueLogo: json['league_logo'] as String?,
);

Map<String, dynamic> _$MatchModelToJson(MatchModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'home_team': instance.homeTeam,
      'away_team': instance.awayTeam,
      'kick_off_time': instance.kickOffTime?.toIso8601String(),
      'score': instance.score,
      'league_name': instance.leagueName,
      'league_logo': instance.leagueLogo,
    };

Team _$TeamFromJson(Map<String, dynamic> json) => Team(
  id: json['id'] as String?,
  name: json['name'] as String?,
  shortName: json['short_name'] as String?,
  logo: json['logo'] as String?,
);

Map<String, dynamic> _$TeamToJson(Team instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'short_name': instance.shortName,
  'logo': instance.logo,
};

Score _$ScoreFromJson(Map<String, dynamic> json) => Score(
  home: (json['home'] as num?)?.toInt(),
  away: (json['away'] as num?)?.toInt(),
  homeHalfTime: (json['home_half_time'] as num?)?.toInt(),
  awayHalfTime: (json['away_half_time'] as num?)?.toInt(),
  homeRedCards: (json['home_red_cards'] as num?)?.toInt(),
  awayRedCards: (json['away_red_cards'] as num?)?.toInt(),
  homeYellowCards: (json['home_yellow_cards'] as num?)?.toInt(),
  awayYellowCards: (json['away_yellow_cards'] as num?)?.toInt(),
  homeCorners: (json['home_corners'] as num?)?.toInt(),
  awayCorners: (json['away_corners'] as num?)?.toInt(),
  homeOvertime: (json['home_overtime'] as num?)?.toInt(),
  awayOvertime: (json['away_overtime'] as num?)?.toInt(),
  homePenalties: (json['home_penalties'] as num?)?.toInt(),
  awayPenalties: (json['away_penalties'] as num?)?.toInt(),
);

Map<String, dynamic> _$ScoreToJson(Score instance) => <String, dynamic>{
  'home': instance.home,
  'away': instance.away,
  'home_half_time': instance.homeHalfTime,
  'away_half_time': instance.awayHalfTime,
  'home_red_cards': instance.homeRedCards,
  'away_red_cards': instance.awayRedCards,
  'home_yellow_cards': instance.homeYellowCards,
  'away_yellow_cards': instance.awayYellowCards,
  'home_corners': instance.homeCorners,
  'away_corners': instance.awayCorners,
  'home_overtime': instance.homeOvertime,
  'away_overtime': instance.awayOvertime,
  'home_penalties': instance.homePenalties,
  'away_penalties': instance.awayPenalties,
};
