import 'package:equatable/equatable.dart';
import 'package:tornet/models/match/match_model.dart';

abstract class MatchesState extends Equatable {
  const MatchesState();

  @override
  List<Object?> get props => [];
}

class MatchesInitial extends MatchesState {
  const MatchesInitial();
}

class MatchesLoading extends MatchesState {
  const MatchesLoading();
}

class MatchesLoaded extends MatchesState {
  final List<MatchModel> matches;
  final List<MatchModel> favoriteClubMatches;

  const MatchesLoaded(this.matches, {this.favoriteClubMatches = const []});

  @override
  List<Object?> get props => [matches, favoriteClubMatches];
}

class MatchesError extends MatchesState {
  final String message;

  const MatchesError(this.message);

  @override
  List<Object?> get props => [message];
}
