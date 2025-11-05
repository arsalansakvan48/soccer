import 'package:dartz/dartz.dart';
import 'package:intl/intl.dart';
import 'package:tornet/core/constants/api_constants.dart';
import 'package:tornet/core/errors/failures.dart';
import 'package:tornet/core/utils/result.dart';
import 'package:tornet/models/match/match_model.dart';
import 'package:tornet/models/match/matches_response.dart';
import 'package:tornet/services/network/network_client.dart';

class MatchesRepository {
  final NetworkClient _networkClient;

  MatchesRepository(this._networkClient);

  FutureResult<(List<MatchModel>, List<MatchModel>)> getTodayMatches() async {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final result = await _networkClient.get(
      ApiConstants.matchesByDayEndpoint,
      includeAuth: true,
      queryParameters: {'date': today},
    );

    return result.fold((failure) => Left(failure), (data) {
      try {
        final parsed = _parseMatchesFlexible(data);
        final favMatches = _extractFavoriteClubMatches(data, today);
        // Filter only today's matches
        final onlyToday = parsed.where((m) {
          if (m.kickOffTime == null) return true; // keep if unknown time
          final ds = DateFormat('yyyy-MM-dd').format(m.kickOffTime!);
          return ds == today;
        }).toList();
        if (onlyToday.isNotEmpty) {
          return Right((onlyToday, favMatches));
        }
        // Fallback: if no matches exactly today, return available matches so UI isn't empty
        return Right((parsed, favMatches));
      } catch (e) {
        return Left(ServerFailure(e.toString()));
      }
    });
  }

  FutureResult<(List<MatchModel>, List<MatchModel>)> getMatchesByDate(
    DateTime date,
  ) async {
    final dateString = DateFormat('yyyy-MM-dd').format(date);
    final result = await _networkClient.get(
      ApiConstants.matchesByDayEndpoint,
      includeAuth: true,
      queryParameters: {'date': dateString},
    );

    return result.fold((failure) => Left(failure), (data) {
      try {
        final parsed = _parseMatchesFlexible(data);
        final favMatches = _extractFavoriteClubMatches(data, dateString);
        final byDate = parsed.where((m) {
          if (m.kickOffTime == null) return true;
          final ds = DateFormat('yyyy-MM-dd').format(m.kickOffTime!);
          return ds == dateString;
        }).toList();
        return Right((byDate, favMatches));
      } catch (e) {
        return Left(ServerFailure(e.toString()));
      }
    });
  }

  // Accepts both legacy { matches, matches_by_date } and new grouped { data: [...] } shapes
  List<MatchModel> _parseMatchesFlexible(Map<String, dynamic> json) {
    // 1) New grouped shape: { data: [ { date, competitions: [ { competition, matches: [...] } ], favClubMatches: [...] }, ... ] }
    if (json['data'] is List) {
      final List<MatchModel> out = [];
      final List dataList = json['data'] as List;
      for (final dayEntry in dataList) {
        if (dayEntry is! Map<String, dynamic>) continue;
        final competitions = dayEntry['competitions'] as List?;
        if (competitions != null) {
          for (final compEntry in competitions) {
            if (compEntry is! Map<String, dynamic>) continue;
            final compObj = compEntry['competition'] as Map<String, dynamic>?;
            final parentLeagueName = compObj != null
                ? (compObj['name'] as String?)
                : null;
            final parentLeagueLogo = compObj != null
                ? (compObj['logo'] as String? ?? compObj['image'] as String?)
                : null;
            final matches = compEntry['matches'] as List?;
            if (matches != null) {
              for (final m in matches) {
                if (m is! Map<String, dynamic>) continue;
                final matchCompetition =
                    m['competition'] as Map<String, dynamic>?;
                final leagueName = matchCompetition != null
                    ? (matchCompetition['name'] as String?)
                    : parentLeagueName;
                final leagueLogo = matchCompetition != null
                    ? (matchCompetition['logo'] as String?)
                    : parentLeagueLogo;
                out.add(_mapRawMatchToModel(m, leagueName, leagueLogo));
              }
            }
          }
        }
        // Note: favClubMatches are extracted separately, not added here
      }
      return out;
    }

    // 2) Legacy flat shapes
    try {
      final matchesResponse = MatchesResponse.fromJson(json);
      if (matchesResponse.matches != null) {
        return matchesResponse.matches!;
      }
      if (matchesResponse.matchesByDate != null) {
        return matchesResponse.matchesByDate!.values.expand((e) => e).toList();
      }
    } catch (_) {}

    return const [];
  }

  List<MatchModel> _extractFavoriteClubMatches(
    Map<String, dynamic> json,
    String dateString,
  ) {
    final List<MatchModel> out = [];
    if (json['data'] is List) {
      final List dataList = json['data'] as List;
      for (final dayEntry in dataList) {
        if (dayEntry is! Map<String, dynamic>) continue;
        final favMatches = dayEntry['favClubMatches'] as List?;
        if (favMatches != null && favMatches.isNotEmpty) {
          for (final item in favMatches) {
            if (item is Map<String, dynamic>) {
              out.add(_mapRawMatchToModel(item, null, null));
            }
          }
        }
      }
    }
    return out;
  }

  MatchModel _mapRawMatchToModel(
    Map<String, dynamic> m,
    String? leagueName,
    String? leagueLogo,
  ) {
    final home = m['home_team'] as Map<String, dynamic>?;
    final away = m['away_team'] as Map<String, dynamic>?;
    final statusDesc = (m['match_status_description'] as String?) ?? '';

    DateTime? ko;
    final time = m['match_time'] as String?; // HH:mm
    final dayStr = (m['match_day'] as String?) ?? m['match_date'] as String?;
    if (dayStr != null && time != null) {
      ko = _parseDateTimeFlexible(dayStr, time);
    }

    return MatchModel(
      id: m['id'] as String?,
      status: _mapStatus(statusDesc),
      homeTeam: Team(
        id: home != null ? home['id'] as String? : null,
        name: home != null ? home['name'] as String? : null,
        shortName: home != null ? home['short_name'] as String? : null,
        logo: home != null ? home['logo'] as String? : null,
        shirt: home != null ? home['shirt'] as String? : null,
        is_default_shirt: home != null
            ? home['is_default_shirt'] as bool?
            : false,
      ),
      awayTeam: Team(
        id: away != null ? away['id'] as String? : null,
        name: away != null ? away['name'] as String? : null,
        shortName: away != null ? away['short_name'] as String? : null,
        logo: away != null ? away['logo'] as String? : null,
        shirt: home != null ? home['shirt'] as String? : null,
        is_default_shirt: home != null
            ? home['is_default_shirt'] as bool?
            : false,
      ),
      kickOffTime: ko,
      score: null, // API provides arrays; skip detailed mapping here
      leagueName: leagueName,
      leagueLogo: leagueLogo,
    );
  }

  String _mapStatus(String desc) {
    final d = desc.toLowerCase();
    if (d.contains('live') || d.contains('in play')) return 'live';
    if (d.contains('half')) return 'halftime';
    if (d.contains('finished') || d.contains('ended') || d.contains('ft')) {
      return 'finished';
    }
    if (d.contains('postponed')) return 'postponed';
    if (d.contains('cancel')) return 'cancelled';
    return 'scheduled';
  }

  DateTime? _parseDateTimeFlexible(String day, String time) {
    // Try ISO yyyy-MM-dd HH:mm
    final candidates = <String>['$day $time'];
    final formats = <String>[
      'yyyy-MM-dd HH:mm',
      'dd/MM/yyyy HH:mm',
      'EEE dd\'\'\' MMM yyyy HH:mm', // e.g., Saturday 11th Oct 2025 00:00 (we won't hit exactly but keep as fallback)
    ];
    for (final c in candidates) {
      for (final f in formats) {
        try {
          return DateFormat(f).parseStrict(c);
        } catch (_) {}
      }
    }
    // If day is wordy like "Saturday 11th Oct 2025" provided in match_date
    try {
      final normalized = _normalizeOrdinalDate(day);
      return DateFormat(
        'EEEE dd MMM yyyy HH:mm',
      ).parseStrict('$normalized $time');
    } catch (_) {}
    return null;
  }

  String _normalizeOrdinalDate(String input) {
    // Remove st/nd/rd/th from day number
    return input.replaceAllMapped(RegExp(r'(\d+)(st|nd|rd|th)'), (match) {
      return match.group(1) ?? '';
    });
  }
}
