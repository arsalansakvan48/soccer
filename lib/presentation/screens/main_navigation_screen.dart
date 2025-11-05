import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tornet/bloc/live_matches/live_matches_bloc.dart';
import 'package:tornet/bloc/live_matches/live_matches_event.dart';
import 'package:tornet/bloc/matches/matches_bloc.dart';
import 'package:tornet/bloc/matches/matches_event.dart';
import 'package:tornet/core/di/service_locator.dart';
import 'package:tornet/presentation/screens/matches_screen.dart';
import 'package:tornet/presentation/widgets/custom_bottom_nav_bar.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 1; // Default to Soccer/Matches screen (index 1)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2224),
      body: _buildCurrentScreen(),
      bottomNavigationBar: SafeArea(
        child: CustomBottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_currentIndex) {
      case 0:
        // Home screen - placeholder for now
        return const Center(
          child: Text(
            'Home',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        );
      case 1:
        // Matches/Soccer screen
        return MultiBlocProvider(
          providers: [
            BlocProvider<MatchesBloc>(
              create: (context) =>
                  getIt<MatchesBloc>()..add(const LoadTodayMatches()),
            ),
            BlocProvider<LiveMatchesBloc>(
              create: (context) =>
                  getIt<LiveMatchesBloc>()..add(const ConnectToLiveMatches()),
            ),
          ],
          child: const MatchesScreen(),
        );
      case 2:
        // T-Shirt screen - placeholder for now
        return const Center(
          child: Text(
            'Teams',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        );
      case 3:
        // Trophy screen - placeholder for now
        return const Center(
          child: Text(
            'Competitions',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        );
      case 4:
        // Grid/Menu screen - placeholder for now
        return const Center(
          child: Text(
            'Menu',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        );
      default:
        return const MatchesScreen();
    }
  }
}
