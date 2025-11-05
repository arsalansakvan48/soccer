import 'package:dartz/dartz.dart';
import 'package:tornet/core/constants/api_constants.dart';
import 'package:tornet/core/errors/failures.dart';
import 'package:tornet/core/utils/result.dart';
import 'package:tornet/models/auth/login_request.dart';
import 'package:tornet/models/auth/login_response.dart';
import 'package:tornet/services/network/network_client.dart';
import 'package:tornet/services/storage/local_storage_service.dart';

class AuthRepository {
  final NetworkClient _networkClient;
  final LocalStorageService _storageService;

  AuthRepository(
    this._networkClient,
    this._storageService,
  );

  FutureResult<LoginResponse> login(LoginRequest request) async {
    final result = await _networkClient.post(
      ApiConstants.loginEndpoint,
      request.toJson(),
      includeAuth: false,
    );

    return result.fold(
      (failure) => Left(failure),
      (data) {
        try {
          final loginResponse = LoginResponse.fromJson(data);
          
          if (loginResponse.accessToken != null) {
            _storageService.saveAccessToken(loginResponse.accessToken!);
            _networkClient.setAccessToken(loginResponse.accessToken);
            
            if (loginResponse.refreshToken != null) {
              _storageService.saveRefreshToken(loginResponse.refreshToken!);
            }
          }

          return Right(loginResponse);
        } catch (e) {
          return Left(ServerFailure(e.toString()));
        }
      },
    );
  }

  Future<void> logout() async {
    await _storageService.clearTokens();
    _networkClient.setAccessToken(null);
  }

  Future<bool> isAuthenticated() async {
    final token = _storageService.getAccessToken();
    if (token != null) {
      _networkClient.setAccessToken(token);
      return true;
    }
    return false;
  }
}

