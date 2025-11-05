import 'package:equatable/equatable.dart';

abstract class MatchesEvent extends Equatable {
  const MatchesEvent();

  @override
  List<Object?> get props => [];
}

class LoadTodayMatches extends MatchesEvent {
  const LoadTodayMatches();
}

class RefreshTodayMatches extends MatchesEvent {
  const RefreshTodayMatches();
}

class LoadMatchesByDate extends MatchesEvent {
  final DateTime date;

  const LoadMatchesByDate(this.date);

  @override
  List<Object?> get props => [date];
}

