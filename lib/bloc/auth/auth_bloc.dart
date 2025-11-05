import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tornet/bloc/auth/auth_event.dart';
import 'package:tornet/bloc/auth/auth_state.dart';
import 'package:tornet/core/errors/failures.dart';
import 'package:tornet/models/auth/login_response.dart';
import 'package:tornet/repositories/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;

  AuthBloc(this._authRepository) : super(const AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<CheckAuthStatus>(_onCheckAuthStatus);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await _authRepository.login(event.loginRequest);

    result.fold(
      (failure) => emit(AuthError(_getErrorMessage(failure))),
      (loginResponse) {
        if (loginResponse.accessToken != null) {
          emit(AuthAuthenticated(loginResponse));
        } else {
          emit(const AuthError('Login failed: No access token received'));
        }
      },
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _authRepository.logout();
    emit(const AuthUnauthenticated());
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatus event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final isAuthenticated = await _authRepository.isAuthenticated();

        if (isAuthenticated) {
      // Create a minimal login response for authenticated state
      // In a real app, you might want to fetch user details here
      emit(AuthAuthenticated(const LoginResponse(success: true)));
    } else {
      emit(const AuthUnauthenticated());
    }
  }

  String _getErrorMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message ?? 'Server error occurred';
    } else if (failure is NetworkFailure) {
      return failure.message ?? 'Network error occurred. Please check your connection.';
    } else if (failure is AuthenticationFailure) {
      return failure.message ?? 'Authentication failed';
    } else {
      return failure.message ?? 'An unknown error occurred';
    }
  }
}

