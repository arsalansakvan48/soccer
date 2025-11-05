import 'package:shared_preferences/shared_preferences.dart';
import 'package:tornet/core/constants/api_constants.dart';

class LocalStorageService {
  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  Future<void> saveAccessToken(String token) async {
    await _prefs.setString(ApiConstants.accessTokenKey, token);
  }

  String? getAccessToken() {
    return _prefs.getString(ApiConstants.accessTokenKey);
  }

  Future<void> saveRefreshToken(String token) async {
    await _prefs.setString(ApiConstants.refreshTokenKey, token);
  }

  String? getRefreshToken() {
    return _prefs.getString(ApiConstants.refreshTokenKey);
  }

  Future<void> clearTokens() async {
    await _prefs.remove(ApiConstants.accessTokenKey);
    await _prefs.remove(ApiConstants.refreshTokenKey);
  }

  Future<bool> clearAll() async {
    return await _prefs.clear();
  }
}

