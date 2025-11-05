class ApiConstants {
  // Base URLs
  static const String baseUrl = 'https://staging.torliga.com/api';
  static const String wsUrl = 'wss://mqtt.staging.torliga.com/app/4bae652d93c285868d11?protocol=7&client=js&version=4.3.1&flash=false';
  
  // API Endpoints
  static const String loginEndpoint = '/v1/auth/login';
  static const String matchesByDayEndpoint = '/v2/matches/byDay';
  
  // WebSocket Channel
  static const String liveMatchesChannel = 'thesports-football.matchs';
  static const String pusherSubscribeEvent = 'pusher:subscribe';
  
  // Headers
  static const String contentTypeHeader = 'Content-Type';
  static const String authorizationHeader = 'Authorization';
  static const String contentTypeJson = 'application/json';
  static const String bearerPrefix = 'Bearer ';
  
  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
}

