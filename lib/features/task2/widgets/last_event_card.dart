import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../utils/time_utils.dart';
import '../riverpod/sync_engine_provider.dart';

class LastEventCard extends ConsumerWidget {
  const LastEventCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final event = ref.watch(syncEngineProvider.select((s) => s.lastEvent));

    if (event == null) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('No events yet'),
        ),
      );
    }

    final displayPayload = Map<String, dynamic>.from(event.payload);
    if (displayPayload.containsKey('sentAt')) {
      displayPayload['sentAt'] = formatTimestamp(displayPayload['sentAt'] as int);
    }

    return Card(
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ID: ${event.id}', style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('Payload: $displayPayload'),
            Text('Scheduled for: ${formatTimestamp(event.effectiveAt)}'),
            const Text('Arrived & Validated'),
          ],
        ),
      ),
    );
  }
}
