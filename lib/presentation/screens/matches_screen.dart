import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// removed unused auth imports
import 'package:tornet/bloc/live_matches/live_matches_bloc.dart';
import 'package:tornet/bloc/live_matches/live_matches_event.dart';
import 'package:tornet/bloc/live_matches/live_matches_state.dart';
import 'package:tornet/bloc/matches/matches_bloc.dart';
import 'package:tornet/bloc/matches/matches_event.dart';
import 'package:tornet/bloc/matches/matches_state.dart';
// import removed: match cards are grouped by league now
import 'package:tornet/presentation/widgets/league_matches_card.dart';
import 'package:tornet/models/match/match_model.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  int _selectedDayIndex = 2; // default to Today in a 5-day window
  late List<DateTime> _days;
  late final PageController _favPageController;
  int _selectedFavIndex = 0;
  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _days = List<DateTime>.generate(
      5,
      (i) => DateTime(now.year, now.month, now.day).add(Duration(days: i - 2)),
    );
    _favPageController = PageController(viewportFraction: 1.0);
    context.read<MatchesBloc>().add(const LoadTodayMatches());
    context.read<LiveMatchesBloc>().add(const ConnectToLiveMatches());
  }

  @override
  void dispose() {
    _favPageController.dispose();
    context.read<LiveMatchesBloc>().add(const DisconnectFromLiveMatches());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Shader linearGradient = const LinearGradient(
      colors: <Color>[Color(0xFF86F14D), Color(0xFFE6FF48)],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ).createShader(const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0));

    return Scaffold(
      backgroundColor: Color(0xFF1E2224),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Stack(
          children: [
            // Background curved header image
            Container(
              height: 150,
              child: Image.asset(
                'assets/images/Subtract.png',
                fit: BoxFit.fitWidth,
                height: 136,
                width: double.infinity,
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Color(0xFF2E3236),
                      ),
                      child: Image.asset(
                        "assets/images/Calendar.png",
                        width: 24,
                        height: 24,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          '0',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            foreground: Paint()..shader = linearGradient,
                          ),
                        ),
                        Text(
                          "point",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RankPill(number: '12', suffix: 'th'),

                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Container(
                            width: 45,
                            height: 50,
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    8,
                                  ), // 8px radius
                                  child: Image.asset(
                                    "assets/images/image 61.png",
                                    width: 44,
                                    height: 44,
                                    fit: BoxFit
                                        .cover, // makes sure image fills nicely
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Color(0xFF2E3236),
                                    ),
                                    height: 20,
                                    width: 20,
                                    child: Center(
                                      child: Image.asset(
                                        "assets/images/star.png",
                                        height: 18,
                                        width: 17,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          '15',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            foreground: Paint()..shader = linearGradient,
                          ),
                        ),
                        Text(
                          "coins",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Color(0xFF2E3236),
                      ),
                      child: Image.asset(
                        "assets/images/Buy.png",
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<LiveMatchesBloc, LiveMatchesState>(
            listener: (context, state) {
              if (state is LiveScoreUpdated) {
                // Refresh matches when live score is updated
                context.read<MatchesBloc>().add(const RefreshTodayMatches());
              } else if (state is LiveMatchesError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
        ],
        child: BlocBuilder<MatchesBloc, MatchesState>(
          builder: (context, state) {
            if (state is MatchesLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is MatchesError) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<MatchesBloc>().add(const LoadTodayMatches());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              );
            }

            if (state is MatchesLoaded) {
              final matches = state.matches;

              if (matches.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.only(top: 30, left: 80),
                  child: Text(
                    'No matches scheduled for today',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<MatchesBloc>().add(const RefreshTodayMatches());
                },
                child: ListView(
                  children: [
                    // Date selector row
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15),
                        ),
                        color: Color(0xFF1E2224),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(
                              0x40FFFFFF,
                            ), // #FFFFFF40 (40 = 25% opacity)
                            offset: Offset(0, 1.5), // x:0, y:-2
                            blurRadius: 1,
                          ),
                        ],
                      ),
                      height: 44,
                      width: double.infinity,
                      child: _DateSelector(
                        days: _days,
                        selectedIndex: _selectedDayIndex,
                        onSelect: (index) {
                          setState(() => _selectedDayIndex = index);
                          context.read<MatchesBloc>().add(
                            LoadMatchesByDate(_days[index]),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.star, color: Color(0xFF9AFF00)),
                        SizedBox(width: 8),
                        Text(
                          'My Favorite Club',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Favorite clubs - horizontal scrollable list
                    if (state.favoriteClubMatches.isNotEmpty)
                      Column(
                        children: [
                          SizedBox(
                            height: 175,
                            child: PageView.builder(
                              controller: _favPageController,
                              onPageChanged: (i) {
                                setState(() {
                                  _selectedFavIndex = i;
                                });
                              },
                              itemCount: state.favoriteClubMatches.length,
                              itemBuilder: (context, index) {
                                final m = state.favoriteClubMatches[index];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: _FavoriteClubBanner(match: m),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ...List<Widget>.generate(
                                  state.favoriteClubMatches.length,
                                  (i) => Padding(
                                    padding: EdgeInsets.only(
                                      right:
                                          i ==
                                              state.favoriteClubMatches.length -
                                                  1
                                          ? 0
                                          : 6,
                                    ),
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 200,
                                      ),
                                      curve: Curves.easeOut,
                                      height: 3,
                                      width: i == _selectedFavIndex ? 36 : 10,
                                      decoration: BoxDecoration(
                                        color: i == _selectedFavIndex
                                            ? const Color(0xFF9AFF00)
                                            : Colors.grey.shade500,
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 12),
                    // Leagues List header
                    Padding(
                      padding: EdgeInsets.only(left: 16, right: 16),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/ball 1 (1).png",
                            width: 20,
                            height: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Leagues List',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const Spacer(),
                          Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF2E3236),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/images/Search.png",
                                  height: 18,
                                  width: 18,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Search',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Matches grouped by league
                    ..._buildLeagueCards(matches),
                    const SizedBox(height: 16),
                  ],
                ),
              );
            }

            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}

List<Widget> _buildLeagueCards(List<MatchModel> matches) {
  final Map<String, List<MatchModel>> grouped = {};
  final Map<String, String?> logos = {};
  for (final m in matches) {
    final key = m.leagueName ?? 'Other';
    grouped.putIfAbsent(key, () => <MatchModel>[]).add(m);
    logos.putIfAbsent(key, () => m.leagueLogo);
  }

  final List<Widget> cards = [];
  grouped.forEach((league, ms) {
    cards.add(
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: LeagueMatchesCard(
          leagueName: league,
          leagueLogo: logos[league],
          matches: ms,
        ),
      ),
    );
  });
  return cards;
}

class _FavoriteClubBanner extends StatelessWidget {
  final MatchModel match;

  const _FavoriteClubBanner({required this.match});

  String _formatTime(DateTime? kickOffTime) {
    if (kickOffTime == null) return '';
    final hour = kickOffTime.hour.toString().padLeft(2, '0');
    final minute = kickOffTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final homeTeamName = match.homeTeam?.name ?? '';
    final homeTeamShort =
        match.homeTeam?.shortName ??
        (match.homeTeam?.name?.isNotEmpty == true
            ? match.homeTeam!.name!.substring(
                0,
                match.homeTeam!.name!.length > 10
                    ? 10
                    : match.homeTeam!.name!.length,
              )
            : '');
    final awayTeamName = match.awayTeam?.name ?? '';
    final awayTeamShort =
        match.awayTeam?.shortName ??
        (match.awayTeam?.name?.isNotEmpty == true
            ? match.awayTeam!.name!.substring(
                0,
                match.awayTeam!.name!.length > 10
                    ? 10
                    : match.awayTeam!.name!.length,
              )
            : '');
    final matchTime = _formatTime(match.kickOffTime);

    final screenWidth = MediaQuery.of(context).size.width;
    final bannerWidth = screenWidth > 400 ? 373.0 : screenWidth - 32;

    return Container(
      height: 165,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Background banner image from design
          Center(
            child: Image.asset(
              'assets/images/Mask group.png',
              width: bannerWidth,
              height: 164,
              fit: BoxFit.cover,
            ),
          ),

          // Content overlay
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth > 400 ? 10 : 5,
              vertical: 12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _TeamCol(
                      name: homeTeamName,
                      short: homeTeamShort,
                      logo: match.homeTeam?.logo,
                      shirt: match.homeTeam?.shirt,
                    ),
                    Text(
                      matchTime,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 28,
                      ),
                    ),
                    _TeamCol(
                      name: awayTeamName,
                      short: awayTeamShort,
                      logo: match.awayTeam?.logo,
                      shirt: match.awayTeam?.shirt,
                      right: true,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 30,
                  width: screenWidth > 400 ? 183 : 150,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E3236),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text('Predict Now'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DateSelector extends StatelessWidget {
  final List<DateTime> days;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const _DateSelector({
    required this.days,
    required this.selectedIndex,
    required this.onSelect,
  });

  String _topLabel(DateTime day, DateTime today) {
    final d = DateTime(today.year, today.month, today.day);
    final target = DateTime(day.year, day.month, day.day);
    final delta = target.difference(d).inDays;
    if (delta == 0) return 'Today';
    if (delta == -1) return 'Yesterday';
    if (delta == 1) return 'Tomorrow';
    return _weekdayAbbr(day.weekday);
  }

  String _weekdayAbbr(int weekday) {
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return names[(weekday + 6) % 7];
  }

  String _bottomLabel(DateTime day) {
    final two = (int n) => n.toString().padLeft(2, '0');
    return '${two(day.day)} ${_monthAbbr(day.month)}';
  }

  String _monthAbbr(int m) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[m - 1];
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    return SizedBox(
      height: 58,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List<Widget>.generate(days.length, (i) {
          final isSelected = i == selectedIndex;
          final top = _topLabel(days[i], today);
          final bottom = _bottomLabel(days[i]);
          return GestureDetector(
            onTap: () => onSelect(i),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: (MediaQuery.of(context).size.width - 32) / 5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    top,
                    style: TextStyle(
                      color: isSelected
                          ? const Color(0xFF9AFF00)
                          : Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    bottom,
                    style: TextStyle(
                      color: isSelected
                          ? const Color(0xFF9AFF00)
                          : Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    height: 2,
                    width: 42,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF9AFF00)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _TeamCol extends StatelessWidget {
  final String name;
  final String short;
  final String? logo;
  final String? shirt;
  final bool right;
  const _TeamCol({
    required this.name,
    required this.short,
    required this.logo,
    required this.shirt,
    this.right = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: right
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.center,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          alignment: Alignment.center,
          child: shirt != null && shirt!.isNotEmpty
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    shirt!,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Text(
                        short,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      );
                    },
                  ),
                )
              : Text(
                  short,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
        ),
        const SizedBox(height: 6),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 125),
          child: Text(
            name,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class RankPill extends StatelessWidget {
  final String number;
  final String suffix;

  const RankPill({super.key, required this.number, required this.suffix});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 18,
      width: 56,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2E32),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              number,
              style: const TextStyle(
                color: Color(0xFF8BF94B), // bright green
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            SizedBox(width: 2),
            Padding(
              padding: EdgeInsets.only(top: 1),
              child: Text(
                suffix,
                style: const TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
