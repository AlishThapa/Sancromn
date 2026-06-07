import 'package:flutter/material.dart';
import 'widgets/native_video_view.dart';

class Task3Page extends StatelessWidget {
  const Task3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 3: Native Video Bridge'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Hardware-Accelerated Native Media Bridge with Real-Time Telemetry',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            NativeVideoView(),
          ],
        ),
      ),
    );
  }
}
