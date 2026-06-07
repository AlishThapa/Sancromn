import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'riverpod/sync_engine_provider.dart';
import 'widgets/full_history_sheet.dart';
import 'widgets/last_event_card.dart';
import 'widgets/sync_info_section.dart';
import '../../utils/time_utils.dart';

class Task2Page extends ConsumerWidget {
  const Task2Page({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(syncEngineProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Task 2: Precision Sync'), backgroundColor: Colors.orangeAccent),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SyncInfoSection(),
            const Divider(),
            const Text('Simulation Control:', style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: .start,
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => notifier.toggleSimulation(true),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade100),
                  child: const Text('Start Stream'),
                ),
                ElevatedButton(
                  onPressed: () => notifier.toggleSimulation(false),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade100),
                  child: const Text('Stop Stream'),
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Text('Last Executed Event:', style: TextStyle(fontWeight: FontWeight.bold)),
            const LastEventCard(),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Event History:', style: TextStyle(fontWeight: FontWeight.bold)),
                TextButton(onPressed: () => FullHistorySheet.show(context), child: const Text('See All')),
              ],
            ),
            const Expanded(child: CompactHistoryList()),
          ],
        ),
      ),
    );
  }
}

class CompactHistoryList extends ConsumerWidget {
  const CompactHistoryList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(syncEngineProvider.select((s) => s.history.length > 10 ? s.history.sublist(0, 10) : s.history));

    return ListView.builder(
      itemCount: history.length,
      itemBuilder: (context, index) {
        final event = history[index];
        return ListTile(
          title: Text(event.id),
          subtitle: Text('Effective: ${formatTimestamp(event.effectiveAt)}'),
          trailing: const Icon(Icons.check_circle, color: Colors.green),
        );
      },
    );
  }
}
