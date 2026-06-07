import 'package:freezed_annotation/freezed_annotation.dart';
import '../services/clock_sync_service.dart';

part 'synchronized_event.freezed.dart';
part 'synchronized_event.g.dart';

@freezed
abstract class SynchronizedEventEnvelope with _$SynchronizedEventEnvelope {
  const SynchronizedEventEnvelope._();

  const factory SynchronizedEventEnvelope({
    required String id,
    required Map<String, dynamic> payload,
    required int effectiveAt, // Server-side execution target (ms)
    required int expiresAt,   // Hard drop deadline (ms)
  }) = _SynchronizedEventEnvelope;

  factory SynchronizedEventEnvelope.fromJson(Map<String, dynamic> json) =>
      _$SynchronizedEventEnvelopeFromJson(json);

  bool isExpired(ClockSyncService syncService) {
    final synchronizedNow = syncService.getSynchronizedServerTime();
    if (synchronizedNow > expiresAt) {
      print('Network Timeout Exception: Event $id arrived too late. ExpiresAt: $expiresAt, CurrentSyncTime: $synchronizedNow');
      return true;
    }
    return false;
  }
}
