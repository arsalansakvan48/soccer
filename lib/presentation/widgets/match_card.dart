import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tornet/core/utils/match_status.dart';
import 'package:tornet/models/match/match_model.dart';

class MatchCard extends StatelessWidget {
  final MatchModel match;

  const MatchCard({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context) {
    final matchStatus = MatchStatus.fromString(match.status);
    final isLive = matchStatus == MatchStatus.live;
    final homeScore = match.score?.home ?? 0;
    final awayScore = match.score?.away ?? 0;

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (match.leagueName != null) ...[
              Row(
                children: [
                  if (match.leagueLogo != null)
                    Image.network(
                      match.leagueLogo!,
                      width: 24,
                      height: 24,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  if (match.leagueLogo != null) const SizedBox(width: 8),
                  Text(
                    match.leagueName!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            Row(
              children: [
                Expanded(
                  child: _buildTeam(
                    context,
                    match.homeTeam?.name ?? 'Home Team',
                    match.homeTeam?.logo,
                    homeScore,
                    isLive,
                  ),
                ),
                const SizedBox(width: 16),
                _buildScoreSection(homeScore, awayScore, isLive),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTeam(
                    context,
                    match.awayTeam?.name ?? 'Away Team',
                    match.awayTeam?.logo,
                    awayScore,
                    isLive,
                    isAway: true,
                  ),
                ),
              ],
            ),
            if (match.kickOffTime != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    DateFormat('MMM dd, yyyy • HH:mm').format(match.kickOffTime!),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTeam(
    BuildContext context,
    String teamName,
    String? teamLogo,
    int score,
    bool isLive, {
    bool isAway = false,
  }) {
    return Column(
      crossAxisAlignment:
          isAway ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
              isAway ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            if (teamLogo != null) ...[
              Image.network(
                teamLogo,
                width: 32,
                height: 32,
                errorBuilder: (_, __, ___) => const Icon(Icons.sports_soccer),
              ),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                teamName,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                textAlign: isAway ? TextAlign.right : TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildScoreSection(int homeScore, int awayScore, bool isLive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isLive ? Colors.red.shade50 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: isLive
            ? Border.all(color: Colors.red, width: 2)
            : null,
      ),
      child: Column(
        children: [
          if (isLive)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'LIVE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          if (isLive) const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$homeScore',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                ' - ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '$awayScore',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

