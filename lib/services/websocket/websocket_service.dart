import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:tornet/core/constants/api_constants.dart';
import 'package:tornet/models/live_score/live_score_event.dart';

class WebSocketService {
  WebSocketChannel? _channel;
  StreamController<LiveScoreEvent>? _eventController;
  Stream<LiveScoreEvent>? _eventStream;
  bool _isSubscribed = false;

  Stream<LiveScoreEvent>? get eventStream => _eventStream;

  Future<void> connect() async {
    try {
      final uri = Uri.parse(ApiConstants.wsUrl);
      _channel = WebSocketChannel.connect(uri);

      _eventController = StreamController<LiveScoreEvent>.broadcast();
      _eventStream = _eventController!.stream;

      _channel!.stream.listen(
        (message) => _handleMessage(message),
        onError: (error) => _eventController?.addError(error),
        onDone: () => _eventController?.close(),
      );

      // Subscribe to live matches channel
      _subscribeToLiveMatches();
    } catch (e) {
      _eventController?.addError(e);
    }
  }

  void _subscribeToLiveMatches() {
    if (_isSubscribed) return;

    final subscribeMessage = {
      'event': ApiConstants.pusherSubscribeEvent,
      'data': {
        'channel': ApiConstants.liveMatchesChannel,
      },
    };

    _channel?.sink.add(jsonEncode(subscribeMessage));
    _isSubscribed = true;
  }

  void _handleMessage(dynamic message) {
    try {
      if (message is String) {
        final data = jsonDecode(message) as Map<String, dynamic>;
        final event = data['event'] as String?;

        if (event == 'score-event') {
          final eventData = data['data'];
          if (eventData is List) {
            for (var item in eventData) {
              if (item is List) {
                try {
                  final liveScoreEvent = LiveScoreEvent.fromList(item);
                  _eventController?.add(liveScoreEvent);
                } catch (e) {
                  // Log error and continue processing other events
                  print('Error parsing live score event: $e');
                }
              }
            }
          }
        }
      }
    } catch (e) {
      _eventController?.addError(e);
    }
  }

  void disconnect() {
    _channel?.sink.close();
    _eventController?.close();
    _isSubscribed = false;
  }

  void dispose() {
    disconnect();
  }
}

