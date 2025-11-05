import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tornet/bloc/matches/matches_event.dart';
import 'package:tornet/bloc/matches/matches_state.dart';
import 'package:tornet/core/errors/failures.dart';
import 'package:tornet/repositories/matches_repository.dart';

class MatchesBloc extends Bloc<MatchesEvent, MatchesState> {
  final MatchesRepository _matchesRepository;

  MatchesBloc(this._matchesRepository) : super(const MatchesInitial()) {
    on<LoadTodayMatches>(_onLoadTodayMatches);
    on<RefreshTodayMatches>(_onRefreshTodayMatches);
    on<LoadMatchesByDate>(_onLoadMatchesByDate);
  }

  Future<void> _onLoadTodayMatches(
    LoadTodayMatches event,
    Emitter<MatchesState> emit,
  ) async {
    emit(const MatchesLoading());

    final result = await _matchesRepository.getTodayMatches();

    result.fold(
      (failure) => emit(MatchesError(_getErrorMessage(failure))),
      (data) => emit(MatchesLoaded(data.$1, favoriteClubMatches: data.$2)),
    );
  }

  Future<void> _onRefreshTodayMatches(
    RefreshTodayMatches event,
    Emitter<MatchesState> emit,
  ) async {
    final result = await _matchesRepository.getTodayMatches();

    result.fold(
      (failure) => emit(MatchesError(_getErrorMessage(failure))),
      (data) => emit(MatchesLoaded(data.$1, favoriteClubMatches: data.$2)),
    );
  }

  Future<void> _onLoadMatchesByDate(
    LoadMatchesByDate event,
    Emitter<MatchesState> emit,
  ) async {
    emit(const MatchesLoading());

    final result = await _matchesRepository.getMatchesByDate(event.date);

    result.fold(
      (failure) => emit(MatchesError(_getErrorMessage(failure))),
      (data) => emit(MatchesLoaded(data.$1, favoriteClubMatches: data.$2)),
    );
  }

  String _getErrorMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message ?? 'Server error occurred';
    } else if (failure is NetworkFailure) {
      return failure.message ??
          'Network error occurred. Please check your connection.';
    } else {
      return failure.message ?? 'An unknown error occurred';
    }
  }
}
