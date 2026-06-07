import 'dart:async';
import 'dart:math';

class ClockSyncService {
  double _offset = 0;
  double _rtt = 0;
  bool _isInitialized = false;

  double get offset => _offset;
  double get rtt => _rtt;
  bool get isInitialized => _isInitialized;

  // Simulate periodic sync pings
  Timer? _syncTimer;

  void startSync() {
    _syncTimer?.cancel();
    _syncTimer = Timer.periodic(const Duration(seconds: 5), (_) => syncClock());
    syncClock(); // Initial sync
  }

  void stopSync() {
    _syncTimer?.cancel();
  }

  Future<void> syncClock() async {
    final t1 = DateTime.now().millisecondsSinceEpoch.toDouble();

    // Simulate network delay and server response
    final response = await _mockServerExchange(t1);
    
    final t2 = response['serverTime']!;
    final t3 = DateTime.now().millisecondsSinceEpoch.toDouble();

    _rtt = t3 - t1;
    _offset = t2 - (t1 + t3) / 2;
    _isInitialized = true;

    print('Clock Sync: RTT=${_rtt.toStringAsFixed(2)}ms, Offset=${_offset.toStringAsFixed(2)}ms');
  }

  int getSynchronizedServerTime() {
    final localTime = DateTime.now().millisecondsSinceEpoch;
    return (localTime + _offset).toInt();
  }

  // Simulates a socket exchange
  Future<Map<String, double>> _mockServerExchange(double t1) async {
    // Random latency between 10ms and 150ms
    final latency = 10.0 + Random().nextDouble() * 140.0;
    await Future.delayed(Duration(milliseconds: latency.toInt()));

    // Server time is local time + some constant drift (e.g., 5 seconds ahead)
    const serverDrift = 5000.0;
    final serverTime = t1 + latency + serverDrift;

    // Return trip latency
    await Future.delayed(Duration(milliseconds: latency.toInt()));

    return {
      'serverTime': serverTime,
    };
  }
}
