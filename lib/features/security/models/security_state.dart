import 'package:freezed_annotation/freezed_annotation.dart';

part 'security_state.freezed.dart';

enum SecurityCheckStatus { pending, verifying, passed, failed }

@freezed
abstract class SecurityState with _$SecurityState {
  const factory SecurityState({
    @Default(false) bool isInitializing,
    @Default(false) bool isCompromised,
    String? failureReason,
    @Default(SecurityCheckStatus.pending) SecurityCheckStatus sslPinningStatus,
    @Default(SecurityCheckStatus.pending) SecurityCheckStatus hardwareKeysStatus,
    @Default(SecurityCheckStatus.pending) SecurityCheckStatus requestSigningStatus,
    @Default(SecurityCheckStatus.pending) SecurityCheckStatus platformAttestationStatus,
  }) = _SecurityState;
}
