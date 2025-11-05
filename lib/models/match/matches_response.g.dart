// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'matches_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchesResponse _$MatchesResponseFromJson(Map<String, dynamic> json) =>
    MatchesResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      matches: (json['matches'] as List<dynamic>?)
          ?.map((e) => MatchModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      matchesByDate: (json['matches_by_date'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as List<dynamic>)
              .map((e) => MatchModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      ),
    );

Map<String, dynamic> _$MatchesResponseToJson(MatchesResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'matches': instance.matches,
      'matches_by_date': instance.matchesByDate,
    };
