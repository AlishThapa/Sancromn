import 'package:flutter/material.dart';
import '../task1/task1_page.dart';
import '../task2/task2_page.dart';
import '../task3/task3_page.dart';
import '../security/security_page.dart';
import 'models/task_model.dart';

class TaskDetailPage extends StatelessWidget {
  final TaskModel task;

  const TaskDetailPage({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task ${task.id} Detail'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
            ),
            const SizedBox(height: 24),
            _SectionHeader(title: 'Objective'),
            Text(task.objective, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 24),
            _SectionHeader(title: 'Technical Requirements'),
            ...task.requirements.map((req) => Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                      Expanded(child: Text(req)),
                    ],
                  ),
                )),
            const SizedBox(height: 100), // Space for bottom button
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16.0),
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () {
            Widget nextPage;
            if (task.id == 1) {
              nextPage = const DashboardPage();
            } else if (task.id == 2) {
              nextPage = const Task2Page();
            } else if (task.id == 3) {
              nextPage = const Task3Page();
            } else {
              nextPage = const SecurityPage();
            }
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => nextPage),
            );
          },
          child: Text(
            'Start Task ${task.id}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
