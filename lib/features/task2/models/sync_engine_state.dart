import 'package:freezed_annotation/freezed_annotation.dart';
import 'synchronized_event.dart';

part 'sync_engine_state.freezed.dart';

@freezed
abstract class SyncEngineState with _$SyncEngineState {
  const factory SyncEngineState({
    SynchronizedEventEnvelope? lastEvent,
    @Default([]) List<SynchronizedEventEnvelope> history,
    @Default(0) int serverTime,
    @Default(0) double offset,
    @Default(0) double rtt,
  }) = _SyncEngineState;
}
