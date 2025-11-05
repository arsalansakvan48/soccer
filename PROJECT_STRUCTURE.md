# TorNET Flutter Project Structure

This document outlines the professional Flutter project structure with BLoC state management, models, and API integration.

## Project Architecture

###  Folder Structure

```
lib/
├── bloc/                    # BLoC State Management
│   ├── auth/               # Authentication BLoC
│   │   ├── auth_bloc.dart
│   │   ├── auth_event.dart
│   │   └── auth_state.dart
│   ├── matches/            # Matches BLoC
│   │   ├── matches_bloc.dart
│   │   ├── matches_event.dart
│   │   └── matches_state.dart
│   └── live_matches/       # Live Matches WebSocket BLoC
│       ├── live_matches_bloc.dart
│       ├── live_matches_event.dart
│       └── live_matches_state.dart
├── core/                    # Core utilities and constants
│   ├── constants/
│   │   └── api_constants.dart
│   ├── di/                  # Dependency Injection
│   │   └── service_locator.dart
│   ├── errors/
│   │   └── failures.dart
│   └── utils/
│       ├── match_status.dart
│       └── result.dart
├── models/                  # Data Models
│   ├── auth/
│   │   ├── login_request.dart
│   │   ├── login_response.dart
│   │   └── *.g.dart (generated)
│   ├── match/
│   │   ├── match_model.dart
│   │   ├── matches_response.dart
│   │   └── *.g.dart (generated)
│   └── live_score/
│       └── live_score_event.dart
├── presentation/           # UI Layer
│   ├── screens/
│   │   ├── login_screen.dart
│   │   ├── matches_screen.dart
│   │   └── main_navigation_screen.dart
│   └── widgets/
│       ├── match_card.dart
│       ├── league_matches_card.dart
│       └── custom_bottom_nav_bar.dart
├── repositories/           # Data Layer
│   ├── auth_repository.dart
│   └── matches_repository.dart
├── services/               # Service Layer
│   ├── network/
│   │   └── network_client.dart
│   ├── storage/
│   │   └── local_storage_service.dart
│   └── websocket/
│       └── websocket_service.dart
└── main.dart               # Application Entry Point
```

## Features Implemented

###  Authentication
- Login with email and password
- Token-based authentication
- Token persistence using SharedPreferences
- Automatic token injection in API requests

###  Today's Matches
- Fetch matches scheduled for today
- RESTful API integration
- Pull-to-refresh functionality
- Error handling with user-friendly messages
- Matches grouped by league
- Date selector with 5-day window

###  Live Matches
- WebSocket connection for real-time updates
- Live score updates
- Automatic match refresh on score events
- Connection state management

###  Favorite Club Matches
- Display favorite club matches in banner
- Dynamic team logos and information
- Support for favorite club match highlighting

###  Bottom Navigation
- Custom bottom navigation bar with 5 tabs
- Home, Matches, Teams, Competitions, Menu
- Smooth animations and selected state indicators

###  Responsive Design
- Adaptive layouts for different screen sizes
- Responsive bottom navigation bar
- Flexible UI components that adapt to screen width

## State Management

The project uses **BLoC (Business Logic Component)** pattern:

- **Events**: User actions that trigger state changes
- **States**: UI representation of the application state
- **BLoC**: Business logic that processes events and emits states

### BLoC Flow:
```
User Action → Event → BLoC → Repository → API Service → Response → State → UI Update
```

## API Integration

### RESTful API
- **NetworkClient**: Handles all HTTP requests
- Automatic Bearer token injection
- Error handling with typed failures
- Result pattern for success/failure handling

### WebSocket
- **WebSocketService**: Manages WebSocket connections
- Automatic subscription to live matches channel
- Real-time event parsing and streaming
- Connection lifecycle management

## Models

All models use **json_serializable** for automatic JSON parsing:
- Run `flutter pub run build_runner build` to generate `.g.dart` files
- Models are immutable using `Equatable`
- Nullable fields for flexible API responses

### Match Model
- Includes team information with logos and short names
- Supports favorite club matches
- Handles match status, scores, and timing information

## Dependency Injection

Using **GetIt** service locator:
- Services registered as singletons
- Repositories registered as lazy singletons
- BLoCs registered as factories (new instance per request)

## Error Handling

Custom failure types:
- `ServerFailure`: Server errors (4xx, 5xx)
- `NetworkFailure`: Network connectivity issues
- `AuthenticationFailure`: Auth-related errors
- `CacheFailure`: Local storage errors
- `UnknownFailure`: Unexpected errors

## Getting Started

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Generate JSON Serialization Files**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

3. **Run the Application**
   ```bash
   flutter run
   ```

## API Endpoints

### Authentication
- **POST** `/v1/auth/login`
  - Body: `{ "email": "flutter@tornet.co", "password": "password" }`
  - Response: `{ "access_token": "...", "refresh_token": "...", "user": {...} }`

### Matches
- **GET** `/v2/matches/byDay?date=YYYY-MM-DD`
  - Headers: `Authorization: Bearer {access_token}`
  - Response: `{ "data": [{ "date": "...", "favClubMatches": [...], "competitions": [...] }] }`
  - Supports grouped matches by date with favorite club matches
  - Returns matches organized by competitions/leagues

### WebSocket
- **URL**: `wss://mqtt.staging.torliga.com/app/4bae652d93c285868d11?protocol=7&client=js&version=4.3.1&flash=false`
- **Channel**: `thesports-football.matchs`
- **Event**: `score-event`
- **Format**: `["match_id", status_code, [home_team_data], [away_team_data], timestamp]`

## Testing

The project structure supports easy testing:
- Unit tests for BLoCs
- Repository tests with mocked services
- Widget tests for UI components

## Responsive Design

The application is designed to be responsive across different screen sizes:
- **Bottom Navigation**: Adapts width based on screen size (max 400px)
- **Login Screen**: Responsive form fields and containers
- **Matches Screen**: Adaptive favorite club banner and team columns
- **Media Queries**: Used throughout for screen size detection
- **Flexible Layouts**: Constraints and maxWidth used for proper scaling

## Best Practices Followed

 **Separation of Concerns**: Clear layer separation (UI, BLoC, Repository, Service)  
 **Single Responsibility**: Each class has one clear purpose  
 **Dependency Injection**: Loose coupling via DI  
 **Error Handling**: Comprehensive error handling at all layers  
 **Type Safety**: Strong typing with null safety  
 **Immutability**: Immutable models and states  
 **Code Generation**: Automatic JSON serialization  
 **Repository Pattern**: Abstraction layer for data sources  
 **Responsive Design**: Adaptive UI for different screen sizes  
 **Custom Widgets**: Reusable UI components  

