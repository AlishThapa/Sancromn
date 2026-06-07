import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/sync_engine_state.dart';
import '../models/synchronized_event.dart';
import '../services/clock_sync_service.dart';
import '../services/execution_queue_service.dart';
import '../services/simulation_service.dart';

part 'sync_engine_provider.g.dart';

@riverpod
class SyncEngineNotifier extends _$SyncEngineNotifier {
  late final ClockSyncService _syncService;
  late final ExecutionQueueService _queueService;
  late final Task2Simulation _simulation;
  Timer? _uiUpdateTimer;

  @override
  SyncEngineState build() {
    _syncService = ClockSyncService();
    _queueService = ExecutionQueueService(_syncService);
    _simulation = Task2Simulation(this, _syncService);

    _syncService.startSync();

    // Listen to executed events
    final subscription = _queueService.executionStream.listen((event) {
      state = state.copyWith(
        lastEvent: event,
        history: [event, ...state.history], // Keep full history
      );
    });

    // Periodic UI update for time/offset display
    _uiUpdateTimer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      state = state.copyWith(
        serverTime: _syncService.getSynchronizedServerTime(),
        offset: _syncService.offset,
        rtt: _syncService.rtt,
      );
    });

    ref.onDispose(() {
      _uiUpdateTimer?.cancel();
      subscription.cancel();
      _syncService.stopSync();
      _queueService.dispose();
      _simulation.stop();
    });

    return const SyncEngineState();
  }

  void receiveEvent(Map<String, dynamic> json) {
    final event = SynchronizedEventEnvelope.fromJson(json);
    _queueService.addEvent(event);
  }

  void toggleSimulation(bool start) {
    if (start) {
      _simulation.start();
    } else {
      _simulation.stop();
    }
  }
}
