import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:tornet/core/constants/api_constants.dart';
import 'package:tornet/core/errors/failures.dart';
import 'package:tornet/core/utils/result.dart';

class NetworkClient {
  final http.Client client;
  String? _accessToken;

  NetworkClient({http.Client? client}) : client = client ?? http.Client();

  void setAccessToken(String? token) {
    _accessToken = token;
  }

  Map<String, String> _getHeaders({bool includeAuth = false}) {
    final headers = <String, String>{
      ApiConstants.contentTypeHeader: ApiConstants.contentTypeJson,
    };

    if (includeAuth && _accessToken != null) {
      headers[ApiConstants.authorizationHeader] =
          '${ApiConstants.bearerPrefix}$_accessToken';
    }

    return headers;
  }

  Future<Result<Map<String, dynamic>>> post(
    String endpoint,
    Map<String, dynamic> body, {
    bool includeAuth = false,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
      final response = await client.post(
        uri,
        headers: _getHeaders(includeAuth: includeAuth),
        body: jsonEncode(body),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return Right(data);
      } else {
        return Left(ServerFailure(data['message'] as String?));
      }
    } catch (e) {
      if (e is FormatException) {
        return const Left(ServerFailure('Invalid response format'));
      }
      return Left(NetworkFailure(e.toString()));
    }
  }

  Future<Result<Map<String, dynamic>>> get(
    String endpoint, {
    bool includeAuth = true,
    Map<String, String>? queryParameters,
  }) async {
    try {
      var uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');

      if (queryParameters != null && queryParameters.isNotEmpty) {
        uri = uri.replace(queryParameters: queryParameters);
      }

      final response = await client.get(
        uri,
        headers: _getHeaders(includeAuth: includeAuth),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return Right(data);
      } else {
        return Left(ServerFailure(data['message'] as String?));
      }
    } catch (e) {
      if (e is FormatException) {
        return const Left(ServerFailure('Invalid response format'));
      }
      return Left(NetworkFailure(e.toString()));
    }
  }
}
