import 'dart:async';
import 'dart:collection';
import '../models/synchronized_event.dart';
import 'clock_sync_service.dart';

class ExecutionQueueService {
  final ClockSyncService _syncService;
  final List<SynchronizedEventEnvelope> _queue = [];
  final StreamController<SynchronizedEventEnvelope> _executionController = 
      StreamController<SynchronizedEventEnvelope>.broadcast();

  Stream<SynchronizedEventEnvelope> get executionStream => _executionController.stream;

  Timer? _schedulerTimer;

  ExecutionQueueService(this._syncService);

  void addEvent(SynchronizedEventEnvelope event) {
    if (event.isExpired(_syncService)) return;

    _queue.add(event);
    _queue.sort((a, b) => a.effectiveAt.compareTo(b.effectiveAt));
    
    _reschedule();
  }

  void _reschedule() {
    _schedulerTimer?.cancel();
    if (_queue.isEmpty) return;

    final nextEvent = _queue.first;
    final now = _syncService.getSynchronizedServerTime();
    final delay = nextEvent.effectiveAt - now;

    if (delay <= 0) {
      _executeNext();
    } else {
      // Use a timer for the next event, but keep it responsive
      // Standard Timer isn't perfectly precise, but for sub-10ms targets,
      // it's usually acceptable if the delay is calculated correctly.
      _schedulerTimer = Timer(Duration(milliseconds: delay), () {
        _checkAndExecute();
      });
    }
  }

  void _checkAndExecute() {
    if (_queue.isEmpty) return;
    
    final now = _syncService.getSynchronizedServerTime();
    while (_queue.isNotEmpty && _queue.first.effectiveAt <= now) {
      _executeNext();
    }
    _reschedule();
  }

  void _executeNext() {
    if (_queue.isEmpty) return;
    final event = _queue.removeAt(0);
    _executionController.add(event);
  }

  void dispose() {
    _schedulerTimer?.cancel();
    _executionController.close();
  }
}
