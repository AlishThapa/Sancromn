import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../utils/time_utils.dart';
import '../riverpod/sync_engine_provider.dart';

class SyncInfoSection extends ConsumerWidget {
  const SyncInfoSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Granular selection to prevent rebuilds if history changes
    final serverTime = ref.watch(syncEngineProvider.select((s) => s.serverTime));
    final offset = ref.watch(syncEngineProvider.select((s) => s.offset));
    final rtt = ref.watch(syncEngineProvider.select((s) => s.rtt));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Server Time: ${formatTimestampWithMs(serverTime)}'),
        Text('Clock Offset: ${offset.toStringAsFixed(2)} ms'),
        Text('RTT: ${rtt.toStringAsFixed(2)} ms'),
      ],
    );
  }
}
