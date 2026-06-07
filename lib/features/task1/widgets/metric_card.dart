import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../utils/time_utils.dart';
import '../riverpod/dashboard_provider.dart';

class MetricCard extends ConsumerWidget {
  final String metricId;
  
  const MetricCard({super.key, required this.metricId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Optimization: Selectively watch only this specific metric
    // This ensures that an update to Metric_A does NOT rebuild Metric_B's card.
    final metric = ref.watch(
      dashboardProvider.select((state) => state.metrics[metricId]),
    );

    if (metric == null) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              metricId.toUpperCase(),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              metric.value.toStringAsFixed(2),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Last update: ${formatTimestamp(metric.timestamp)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
