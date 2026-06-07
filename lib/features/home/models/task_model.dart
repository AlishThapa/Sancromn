class TaskModel {
  final int id;
  final String title;
  final String objective;
  final List<String> requirements;

  const TaskModel({
    required this.id,
    required this.title,
    required this.objective,
    required this.requirements,
  });
}

const List<TaskModel> tasksList = [
  TaskModel(
    id: 1,
    title: 'High-Frequency Multi-Threaded Architecture & Frame Budgeting',
    objective: 'Implement a performance-isolated real-time state machine in Flutter capable of processing high-velocity data feeds without blocking the main UI thread.',
    requirements: [
      'Isolate Architecture: Move all incoming network data handling, byte stream listening, and heavy JSON serialization/deserialization into a long-lived Background Dart Isolate. Establish communication with the main isolate using bidirectional SendPort and ReceivePort streams.',
      'Memory Optimization: Use zero-copy or memory-efficient data structures (such as TransferableTypedData) to pass parsed payloads across the isolate boundary to eliminate Garbage Collection (GC) spikes on the main thread.',
      'Frame-Budgeting & Throttling: Implement a client-side frame-budgeting or UI throttling mechanism on the main isolate. The user interface must selectively batch or discard rendering updates if processing them would breach the 8.3ms (120Hz) or 16.6ms (60Hz) layout allocation window.',
      'State Diffing: Implement structured, granular state diffing to ensure only modified leaf nodes rebuild in the widget tree, maintaining a locked 60/120 FPS under a simulated stream load of 100+ updates per second.',
    ],
  ),
  TaskModel(
    id: 2,
    title: 'High-Precision Network Synchronization Engine',
    objective: 'Build a client-side scheduling engine that guarantees synchronized execution of time-sensitive payloads across varying network latencies.',
    requirements: [
      'Clock Drift Correction: Implement a continuous, low-overhead clock synchronization module (similar to NTP or Christian\'s algorithm) over a live socket connection. The client must dynamically calculate Round-Trip Time (\$RTT) and maintain a local device clock offset relative to a synchronized server time.',
      'Deterministic Execution Scheduler: Parse incoming event envelopes containing a server-side execution target (effective_at) and a hard drop deadline (expires_at).',
      'Payload Queueing: Design a precise queueing system that holds received packets and fires their corresponding UI executions exactly at the calculated effective_at timestamp (with a target accuracy of sub-10ms), completely decoupling the physical network arrival time from the user-facing execution time.',
      'Timeout Handling: Gracefully catch and drop packets whose real-world delivery latency causes them to arrive past their authoritative expires_at threshold.',
    ],
  ),
  TaskModel(
    id: 3,
    title: 'Hardware-Accelerated Native Video Player Bridge',
    objective: 'Create a custom cross-platform bridge linking native low-level media players to a Flutter UI with a continuous diagnostics pipeline.',
    requirements: [
      'Scratch Native Implementation: Without relying on pre-existing community video plugins, write a native media player integration from scratch using AVPlayer (Swift/Obj-C) for iOS and Media3 ExoPlayer (Kotlin/Java) for Android.',
      'Hardware Enforcement: Ensure full hardware decoding is strictly enforced at the native OS layer.',
      'Telemetry Event Stream: Establish a continuous native EventChannel to pipe real-time playback diagnostics into the Flutter layer. The channel must transmit data on: Live edge offset (ms), Current buffer size, Playing chunk bitrate, and Cumulative hardware dropped frames.',
      'Adaptive Fallback State Machine: Build an adaptive quality/protocol fallback engine inside the client repository. If the native player logs recurring buffer stalls or throughput drops below a set threshold, the engine must smoothly transition from low-latency stream profiles to standard chunked configurations without disrupting the surrounding app state.',
    ],
  ),
  TaskModel(
    id: 4,
    title: 'Cryptographic Request Hardening & Integrity Checks',
    objective: 'Secure the mobile application against client-side tampering, reverse engineering, and automated message intercept attacks.',
    requirements: [
      'SSL/TLS Pinning: Implement strict certificate or public key hash pinning within the application network layer to block Man-In-The-Middle (MITM) inspection.',
      'Hardware-Backed Key Generation: Utilize the iOS Secure Enclave (Keychain) and Android Keystore system to generate and securely isolate device-specific cryptographic key pairs.',
      'Cryptographic Request Signing: Automatically sign all outgoing high-priority network payloads on the device using an HMAC or hardware-bound key signature before transmission.',
      'Platform Integrity Auditing: Integrate active platform attestation mechanisms (Apple DeviceCheck / App Attest and Android Play Integrity API) to detect root/jailbreak profiles or emulators.',
    ],
  ),
];
