import 'dart:async';
import 'dart:convert';
import 'dart:isolate';
import 'dart:typed_data';

/// Entry point for the background isolate.
void backgroundIsolateEntryPoint(SendPort mainSendPort) {
  final receivePort = ReceivePort();
  
  // Handshake: send the background SendPort to the main isolate
  mainSendPort.send(receivePort.sendPort);

  // Listen for messages from the main isolate (control messages)
  receivePort.listen((message) {
    if (message == 'stop') {
      receivePort.close();
      Isolate.current.kill();
    }
  });

  // Mock data generator loop - 100 times per second (every 10ms)
  Timer.periodic(const Duration(milliseconds: 10), (timer) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    
    // 1. Simulate receiving raw JSON bytes from a source
    final mockJson = jsonEncode({
      'timestamp': timestamp,
      'metrics': {
        'metric_a': (timestamp % 1000) / 10.0,
        'metric_b': (timestamp % 500) / 5.0,
        'metric_c': (timestamp % 2000) / 20.0,
      }
    });
    final rawBytes = Uint8List.fromList(utf8.encode(mockJson));

    // 2. HEAVY PROCESSING: Parse JSON in the background isolate
    final Map<String, dynamic> parsed = jsonDecode(utf8.decode(rawBytes));
    final metrics = parsed['metrics'] as Map<String, dynamic>;
    
    // 3. ZERO-COPY OPTIMIZATION: Pack into a Float64List for TransferableTypedData
    // Format: [timestamp, valA, valB, valC]
    final dataBuffer = Float64List(4);
    dataBuffer[0] = (parsed['timestamp'] as int).toDouble();
    dataBuffer[1] = (metrics['metric_a'] as num).toDouble();
    dataBuffer[2] = (metrics['metric_b'] as num).toDouble();
    dataBuffer[3] = (metrics['metric_c'] as num).toDouble();

    final transferable = TransferableTypedData.fromList([dataBuffer.buffer.asUint8List()]);
    mainSendPort.send(transferable);
  });
}

class BackgroundDataService {
  Isolate? _isolate;
  ReceivePort? _receivePort;
  SendPort? _backgroundSendPort;
  
  final _dataStreamController = StreamController<Float64List>.broadcast();
  Stream<Float64List> get dataStream => _dataStreamController.stream;

  Future<void> init() async {
    _receivePort = ReceivePort();

    _isolate = await Isolate.spawn(
      backgroundIsolateEntryPoint,
      _receivePort!.sendPort,
    );

    _startListening();
  }

  void _startListening() async {
    await for (final message in _receivePort!) {
      if (message is SendPort) {
        _backgroundSendPort = message;
      } else if (message is TransferableTypedData) {
        // Materialize the zero-copy buffer
        final bytes = message.materialize().asUint8List();
        _dataStreamController.add(bytes.buffer.asFloat64List());
      }
    }
  }

  void dispose() {
    _backgroundSendPort?.send('stop');
    _receivePort?.close();
    _isolate?.kill();
    _dataStreamController.close();
  }
}
