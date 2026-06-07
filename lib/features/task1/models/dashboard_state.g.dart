// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardMetric _$DashboardMetricFromJson(Map<String, dynamic> json) =>
    _DashboardMetric(
      id: json['id'] as String,
      value: (json['value'] as num).toDouble(),
      timestamp: (json['timestamp'] as num).toInt(),
    );

Map<String, dynamic> _$DashboardMetricToJson(_DashboardMetric instance) =>
    <String, dynamic>{
      'id': instance.id,
      'value': instance.value,
      'timestamp': instance.timestamp,
    };

_DashboardState _$DashboardStateFromJson(Map<String, dynamic> json) =>
    _DashboardState(
      metrics:
          (json['metrics'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              DashboardMetric.fromJson(e as Map<String, dynamic>),
            ),
          ) ??
          const {},
      lastUpdateTimestamp: (json['lastUpdateTimestamp'] as num?)?.toInt() ?? 0,
      isSimulationRunning: json['isSimulationRunning'] as bool? ?? true,
    );

Map<String, dynamic> _$DashboardStateToJson(_DashboardState instance) =>
    <String, dynamic>{
      'metrics': instance.metrics,
      'lastUpdateTimestamp': instance.lastUpdateTimestamp,
      'isSimulationRunning': instance.isSimulationRunning,
    };
