# TorNET - Flutter Assignment

A professional Flutter application built with BLoC state management, featuring authentication, today's matches, and live score updates via WebSocket.

##  Features

-  **Authentication**: Login with email and password
-  **Today's Matches**: Display matches scheduled for today
-  **Live Matches**: Real-time score updates via WebSocket
-  **BLoC State Management**: Clean architecture with BLoC pattern
-  **Repository Pattern**: Data abstraction layer
-  **Dependency Injection**: Using GetIt service locator
-  **Error Handling**: Comprehensive error handling at all layers

##  Project Structure

```
lib/
├── bloc/              # BLoC State Management (Auth, Matches, Live Matches)
├── core/              # Constants, Errors, Utilities, DI
├── models/            # Data Models (with JSON serialization)
├── presentation/      # UI Layer (Screens & Widgets)
├── repositories/      # Data Layer (Repository Pattern)
├── services/          # Service Layer (Network, Storage, WebSocket)
└── main.dart          # Application Entry Point
```

##  Setup Instructions

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Generate JSON Serialization Files

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Run the Application

```bash
flutter run
```

##  API Integration

### Authentication
- **Endpoint**: `POST /v1/auth/login`
- **Credentials**: 
  - Email: `flutter@tornet.co`
  - Password: `password`

### Today's Matches
- **Endpoint**: `GET /v2/matches/byDay`
- **Authorization**: Bearer Token (automatically injected)

### Live Matches (WebSocket)
- **URL**: `wss://mqtt.staging.torliga.com/app/4bae652d93c285868d11?protocol=7&client=js&version=4.3.1&flash=false`
- **Channel**: `thesports-football.matchs`
- **Event**: `score-event`

##  Architecture

### BLoC Pattern
- **Events**: User actions that trigger state changes
- **States**: UI representation of application state
- **BLoC**: Business logic processing events and emitting states

### Repository Pattern
- Abstracts data sources (API, Local Storage)
- Single source of truth for data access
- Easy to mock for testing

### Dependency Injection
- Using GetIt service locator
- Services registered as singletons
- BLoCs registered as factories

##  Dependencies

- `flutter_bloc`: State management
- `http`: RESTful API calls
- `web_socket_channel`: WebSocket connections
- `json_annotation` & `json_serializable`: JSON serialization
- `get_it`: Dependency injection
- `shared_preferences`: Local storage
- `dartz`: Functional programming (Either for error handling)
- `equatable`: Value equality
- `intl`: Date formatting

##  Documentation

See [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md) for detailed project structure and architecture documentation.

##  UI Screens

1. **Login Screen**: Email and password authentication
2. **Matches Screen**: List of today's matches with pull-to-refresh
   - Displays match cards with team names, logos, and scores
   - Shows live match indicator
   - Automatically refreshes on live score updates

##  Security

- Access tokens stored securely using SharedPreferences
- Bearer token automatically injected in authenticated requests
- Token persistence across app restarts

##  Testing

The project structure supports:
- Unit tests for BLoCs
- Repository tests with mocked services
- Widget tests for UI components

##  Notes

- All models use `json_serializable` for automatic JSON parsing
- Models are immutable using `Equatable`
- Error handling with typed failures for better error messages
- WebSocket automatically subscribes to live matches channel on connection

##  Development

This project follows Flutter best practices:
- Clean architecture
- Separation of concerns
- Type safety with null safety
- Immutable models and states
- Comprehensive error handling

---

Built with  using Flutter

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
