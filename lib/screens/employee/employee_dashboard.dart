import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_hub/controllers/auth_controller.dart';
import 'package:task_hub/controllers/task_controller.dart';
import 'package:task_hub/widgets/container_widget.dart';

class EmployeeDashboard extends StatelessWidget {
  const EmployeeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final taskController = Get.put(TaskController());
    final email = auth.firebaseUser.value?.email ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee Dashboard'),
        actions: [
          IconButton(
            onPressed: () => auth.logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: taskController.getTasksForEmployee(email),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final tasks = snapshot.data!.docs;
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks assigned.'));
          }

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  title: Text(task['title']),
                  subtitle: Row(
                    children: [
                      Text('Status:'),
                      SizedBox(width: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 8,
                        ),
                        decoration: BoxDecoration(
                          color: task['status'] == 'Completed'
                              ? Colors.green
                              : task['status'] == 'Pending'
                              ? Colors.red
                              : Colors.orange,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${task['status']} ',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) =>
                        taskController.updateTaskStatus(task.id, value),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'Pending',
                        child: ContainerWidget(
                          title: Text("Pending"),
                          color: Colors.red,
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'In Progress',
                        child: ContainerWidget(
                          title: Text("In Progress"),
                          color: Colors.orange,
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'Completed',
                        child: ContainerWidget(
                          title: Text("Completed"),
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
