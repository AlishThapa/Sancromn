# Sancromn Task - Advanced Flutter Implementation

This project showcases advanced Flutter engineering across four critical domains: High-frequency data handling, precision network synchronization, native hardware integration, and cryptographic security.

---

## Task 1: High-Frequency Multi-Threaded Architecture & Frame Budgeting

### **Question/Objective**
Implement a performance-isolated real-time state machine in Flutter capable of processing high-velocity data feeds without blocking the main UI thread.

### **Requirement**
- **Isolate Architecture**: Move heavy JSON serialization/deserialization into a background isolate.
- **Memory Optimization**: Use `TransferableTypedData` for zero-copy memory optimization.
- **Frame-Budgeting & Throttling**: Implement client-side frame-budgeting to prevent UI choking.
- **State Diffing**: Maintain 60/120 FPS under 100+ updates per second using granular rebuilds.

### **Explanation of what we have done**
We implemented a `BackgroundDataService` that spawns a dedicated Dart Isolate for processing simulated high-frequency network data. To avoid GC spikes, we used `TransferableTypedData` to pass binary-packed metrics between isolates. In the `DashboardNotifier`, we implemented a **Frame Budgeting** mechanism using `SchedulerBinding.instance.addPostFrameCallback` which batches incoming updates and only flushes them to the UI once per frame, ensuring the application remains responsive even at 100Hz update rates.

### **Key Files**
- [`task1_page.dart`](lib/features/task1/task1_page.dart)
- [`dashboard_provider.dart`](lib/features/task1/riverpod/dashboard_provider.dart)
- [`background_data_service.dart`](lib/services/background_data_service.dart)

---

## Task 2: High-Precision Network Synchronization Engine

### **Question/Objective**
Build a client-side scheduling engine that guarantees synchronized execution of time-sensitive payloads across varying network latencies.

### **Requirement**
- **Clock Drift Correction**: Implement a clock synchronization module (NTP-like) to calculate RTT and server offset.
- **Deterministic Execution Scheduler**: Parse events with `effective_at` and `expires_at` targets.
- **Payload Queueing**: Fire UI executions exactly at the calculated `effective_at` timestamp.
- **Timeout Handling**: Drop packets that arrive past their `expires_at` threshold.

### **Explanation of what we have done**
We built a precision sync engine that maintains a local clock offset by periodically calculating Round-Trip Time (RTT). The system parses incoming events and places them into a high-precision execution queue. Instead of executing immediately upon arrival, the `ExecutionQueueService` uses a high-resolution timer to trigger the event callback at the precise server-designated `effective_at` time, accounting for the calculated clock drift. Stale packets arriving after their `expires_at` deadline are automatically discarded.

### **Key Files**
- [`task2_page.dart`](lib/features/task2/task2_page.dart)
- [`sync_engine_provider.dart`](lib/features/task2/riverpod/sync_engine_provider.dart)
- [`clock_sync_service.dart`](lib/features/task2/services/clock_sync_service.dart)

---

## Task 3: Hardware-Accelerated Native Video Player Bridge

### **Question/Objective**
Create a custom cross-platform bridge linking native low-level media players to a Flutter UI with a continuous diagnostics pipeline.

### **Requirement**
- **Scratch Native Implementation**: Custom integration using Media3 ExoPlayer (Android) and AVPlayer (iOS).
- **Hardware Enforcement**: Ensure full hardware decoding at the native OS layer.
- **Telemetry Event Stream**: Pipe real-time diagnostics (bitrate, buffer, dropped frames) via `EventChannel`.
- **Adaptive Fallback State Machine**: Implement an engine that transitions between stream profiles based on performance metrics.

### **Explanation of what we have done**
A custom `Texture` based video player was implemented on Android using **ExoPlayer**. The bridge uses a `MethodChannel` for control (play, pause, seek) and an `EventChannel` for streaming real-time telemetry like buffer size and bitrate. On the Flutter side, a `VideoFallbackEngine` monitors these telemetry events; if it detects persistent buffering or low throughput, it triggers a state transition to a lower-resolution or alternative stream profile to ensure continuous playback.

### **Key Files**
- [`MainActivity.kt`](android/app/src/main/kotlin/com/example/sancromn_task/MainActivity.kt)
- [`native_video_view.dart`](lib/features/task3/widgets/native_video_view.dart)
- [`video_fallback_engine_provider.dart`](lib/features/task3/riverpod/video_fallback_engine_provider.dart)

---

## Task 4: Cryptographic Request Hardening & Integrity Checks

### **Question/Objective**
Secure the mobile application against client-side tampering, reverse engineering, and automated message intercept attacks.

### **Requirement**
- **SSL/TLS Pinning**: Block MITM inspection with certificate fingerprint validation.
- **Hardware-Backed Key Generation**: Use Android Keystore / iOS Secure Enclave for key pairs.
- **Cryptographic Request Signing**: Sign high-priority payloads using HMAC or hardware-bound keys.
- **Platform Integrity Auditing**: Use Play Integrity / App Attest to detect root, jailbreak, or emulators.

### **Explanation of what we have done**
We implemented a multi-layered security strategy. For platform integrity, `MainActivity.kt` performs root and emulator detection, which is queried by the `IntegrityService`. For network security, we implemented a `SecureNetworkService` that performs hardware-backed key generation and signs every outgoing request. The `SecurityHardeningNotifier` orchestrates these checks on app startup, providing a real-time security audit dashboard that flags the environment as "Compromised" if any integrity or pinning checks fail.

### **Key Files**
- [`security_page.dart`](lib/features/security/security_page.dart)
- [`MainActivity.kt`](android/app/src/main/kotlin/com/example/sancromn_task/MainActivity.kt)
- [`security_hardening_notifier.dart`](lib/features/security/riverpod/security_hardening_notifier.dart)
# Sancromn
