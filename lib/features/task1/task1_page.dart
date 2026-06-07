import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'riverpod/dashboard_provider.dart';
import 'widgets/metric_card.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRunning = ref.watch(
      dashboardProvider.select((state) => state.isSimulationRunning),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('High-Frequency Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: isRunning ? Colors.green : Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  isRunning ? 'RUNNING' : 'STOPPED',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              isRunning
                  ? 'Simulating 100 updates/sec with Frame Budgeting'
                  : 'Simulation has stopped or is lagging',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isRunning ? Colors.black : Colors.red,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                children: const [
                  MetricCard(metricId: 'metric_a'),
                  MetricCard(metricId: 'metric_b'),
                  MetricCard(metricId: 'metric_c'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
