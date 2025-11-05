import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import 'package:tornet/models/match/match_model.dart';

part 'matches_response.g.dart';

@JsonSerializable()
class MatchesResponse extends Equatable {
  final bool? success;
  final String? message;
  final List<MatchModel>? matches;
  @JsonKey(name: 'matches_by_date')
  final Map<String, List<MatchModel>>? matchesByDate;

  const MatchesResponse({
    this.success,
    this.message,
    this.matches,
    this.matchesByDate,
  });

  factory MatchesResponse.fromJson(Map<String, dynamic> json) =>
      _$MatchesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MatchesResponseToJson(this);

  @override
  List<Object?> get props => [success, message, matches, matchesByDate];
}

