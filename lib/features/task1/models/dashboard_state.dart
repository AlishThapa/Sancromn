import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_state.freezed.dart';
part 'dashboard_state.g.dart';

@freezed
abstract class DashboardMetric with _$DashboardMetric {
  const factory DashboardMetric({
    required String id,
    required double value,
    required int timestamp,
  }) = _DashboardMetric;

  factory DashboardMetric.fromJson(Map<String, dynamic> json) =>
      _$DashboardMetricFromJson(json);
}

@freezed
abstract class DashboardState with _$DashboardState {
  const factory DashboardState({
    @Default({}) Map<String, DashboardMetric> metrics,
    @Default(0) int lastUpdateTimestamp,
    @Default(true) bool isSimulationRunning,
  }) = _DashboardState;

  factory DashboardState.fromJson(Map<String, dynamic> json) =>
      _$DashboardStateFromJson(json);
}
