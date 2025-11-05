import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tornet/core/utils/match_status.dart';
import 'package:tornet/models/match/match_model.dart';

class LeagueMatchesCard extends StatelessWidget {
  final String leagueName;
  final String? leagueLogo;
  final List<MatchModel> matches;

  const LeagueMatchesCard({
    super.key,
    required this.leagueName,
    required this.leagueLogo,
    required this.matches,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF2A2E32),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 8),
            for (final m in matches) _buildRow(context, m),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFF3A3F44),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          if (leagueLogo != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                leagueLogo!,
                width: 20,
                height: 20,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(
              leagueName,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            height: 24,
            width: 101,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9AFF00),
                foregroundColor: const Color(0xFF1E2224),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text('Predict Now'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(BuildContext context, MatchModel match) {
    final status = MatchStatus.fromString(match.status);
    final isLive = status == MatchStatus.live;
    final home = match.homeTeam?.name ?? 'Home';
    final away = match.awayTeam?.name ?? 'Away';
    final homeLogo = match.homeTeam?.shirt;
    final awayLogo = match.awayTeam?.shirt;

    final scoreOrTime = isLive
        ? '${match.score?.home ?? 0}  -  ${match.score?.away ?? 0}'
        : (match.kickOffTime != null
              ? DateFormat('HH:mm').format(match.kickOffTime!)
              : '—');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      child: Row(
        children: [
          _buildStatusPill(status),
          const SizedBox(width: 8),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    home,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                  ),
                ),
                const SizedBox(width: 8),
                _teamChip(homeLogo),
              ],
            ),
          ),
          SizedBox(
            width: 64,
            child: Center(
              child: Text(
                scoreOrTime,
                style: TextStyle(
                  color: isLive ? Colors.white : Colors.white70,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _teamChip(awayLogo),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    away,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _teamChip(String? logoUrl) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(6)),
      clipBehavior: Clip.antiAlias,
      child: logoUrl != null
          ? Image.network(
              logoUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.sports_soccer, size: 22),
            )
          : const Icon(Icons.sports_soccer, size: 22),
    );
  }

  Widget _buildStatusPill(MatchStatus status) {
    Color bg;
    String label;

    switch (status) {
      case MatchStatus.live:
        bg = const Color(0xFF2ECC71);
        label = 'LIVE';
        break;
      case MatchStatus.halftime:
        bg = const Color(0xFF2ECC71);
        label = 'HT';
        break;
      case MatchStatus.finished:
        bg = Colors.grey;
        label = 'FT';
        break;
      default:
        bg = const Color(0xFF2A2E32);
        label = '';
    }

    if (label.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
