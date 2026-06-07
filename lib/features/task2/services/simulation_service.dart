import 'dart:async';
import 'dart:math';
import '../riverpod/sync_engine_provider.dart';
import 'clock_sync_service.dart';

class Task2Simulation {
  final SyncEngineNotifier notifier;
  final ClockSyncService syncService;
  bool _isRunning = false;
  Timer? _timer;

  Task2Simulation(this.notifier, this.syncService);

  void start() {
    _isRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 2), (_) => _generateEvent());
  }

  void stop() {
    _isRunning = false;
    _timer?.cancel();
  }

  void _generateEvent() async {
    if (!_isRunning) return;

    final serverNow = syncService.getSynchronizedServerTime();
    
    // Schedule event to be effective 500ms in the future
    final effectiveAt = serverNow + 500;
    // Hard deadline: 200ms after effectiveAt
    final expiresAt = effectiveAt + 200;

    final eventId = 'evt_${Random().nextInt(10000)}';
    final payload = {'msg': 'Hello from $eventId', 'sentAt': serverNow};

    final eventJson = {
      'id': eventId,
      'payload': payload,
      'effectiveAt': effectiveAt,
      'expiresAt': expiresAt,
    };

    // Simulate random network lag between 5ms and 500ms
    final lag = 5 + Random().nextInt(495);
    print('Simulation: Sending event $eventId with $lag ms lag...');

    await Future.delayed(Duration(milliseconds: lag));

    notifier.receiveEvent(eventJson);
  }
}
