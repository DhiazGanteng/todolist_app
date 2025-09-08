import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/todo_controller.dart';

class HistoryPage extends GetView<TodoController> {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: Obx(() {
        final completed = controller.completedTodos; // ✅ langsung pakai controller
        if (completed.isEmpty) {
          return const Center(child: Text("Belum ada todo yang selesai"));
        }
        return ListView.builder(
          itemCount: completed.length,
          itemBuilder: (context, index) {
            final todo = completed[index];
            return ListTile(
              title: Text(todo.title),
              subtitle: Text(todo.description),
              trailing: const Icon(Icons.check, color: Colors.green),
            );
          },
        );
      }),
    );
  }
}
