import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_9/task_provider.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TaskProvider>().tasks;

    return Scaffold(
      appBar: AppBar(title: const Text('Tasks Provider Example')),
      body: tasks.isEmpty
          ? const Center(child: Text('Список задач пуст'))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return ListTile(
                  title: Text(task),
                  onLongPress: () {
                    context.read<TaskProvider>().removeTask(index);
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<TaskProvider>().addTask('Новая задача');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
