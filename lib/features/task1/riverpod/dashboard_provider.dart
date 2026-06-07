import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/scheduler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../services/background_data_service.dart';
import '../models/dashboard_state.dart';

part 'dashboard_provider.g.dart';

@riverpod
class DashboardNotifier extends _$DashboardNotifier {
  late final BackgroundDataService _dataService;
  
  // Internal buffer to accumulate updates before flushing to UI
  final Map<String, DashboardMetric> _buffer = {};
  bool _isFramePending = false;
  bool _isDisposed = false;
  Timer? _inactivityTimer;

  @override
  DashboardState build() {
    _dataService = BackgroundDataService();
    
    // Start the isolate
    _dataService.init();

    // Listen to the high-velocity stream
    final subscription = _dataService.dataStream.listen(_onDataReceived);

    _resetInactivityTimer();

    ref.onDispose(() {
      _isDisposed = true;
      _inactivityTimer?.cancel();
      subscription.cancel();
      _dataService.dispose();
    });

    return const DashboardState();
  }

  void _resetInactivityTimer() {
    _inactivityTimer?.cancel();
    _inactivityTimer = Timer(const Duration(seconds: 1), () {
      if (!_isDisposed) {
        state = state.copyWith(isSimulationRunning: false);
      }
    });
  }

  void _onDataReceived(Float64List data) {
    if (_isDisposed) return;

    if (!state.isSimulationRunning) {
      state = state.copyWith(isSimulationRunning: true);
    }
    _resetInactivityTimer();

    // 1. Data is already parsed and packed into a binary float list in the isolate
    final int timestamp = data[0].toInt();
    
    // 2. Buffer the updates
    _buffer['metric_a'] = DashboardMetric(id: 'metric_a', value: data[1], timestamp: timestamp);
    _buffer['metric_b'] = DashboardMetric(id: 'metric_b', value: data[2], timestamp: timestamp);
    _buffer['metric_c'] = DashboardMetric(id: 'metric_c', value: data[3], timestamp: timestamp);

    // 3. Frame Budgeting / Throttling
    if (!_isFramePending) {
      _isFramePending = true;
      
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (_isDisposed) return;
        _flushBuffer();
      });

      // FIX: Ensure a frame is actually scheduled so the callback above runs
      // even if the UI is otherwise static.
      SchedulerBinding.instance.scheduleFrame();
    }
  }

  void _flushBuffer() {
    if (_buffer.isEmpty) {
      _isFramePending = false;
      return;
    }

    // Update state with the batched/buffered metrics
    state = state.copyWith(
      metrics: {
        ...state.metrics,
        ..._buffer,
      },
      lastUpdateTimestamp: DateTime.now().millisecondsSinceEpoch,
    );

    // Clear buffer and reset pending flag
    _buffer.clear();
    _isFramePending = false;
  }
}
