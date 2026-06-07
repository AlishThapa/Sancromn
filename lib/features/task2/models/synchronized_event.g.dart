// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'synchronized_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SynchronizedEventEnvelope _$SynchronizedEventEnvelopeFromJson(
  Map<String, dynamic> json,
) => _SynchronizedEventEnvelope(
  id: json['id'] as String,
  payload: json['payload'] as Map<String, dynamic>,
  effectiveAt: (json['effectiveAt'] as num).toInt(),
  expiresAt: (json['expiresAt'] as num).toInt(),
);

Map<String, dynamic> _$SynchronizedEventEnvelopeToJson(
  _SynchronizedEventEnvelope instance,
) => <String, dynamic>{
  'id': instance.id,
  'payload': instance.payload,
  'effectiveAt': instance.effectiveAt,
  'expiresAt': instance.expiresAt,
};
