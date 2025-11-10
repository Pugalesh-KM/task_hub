import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_hub/controllers/auth_controller.dart';
import 'package:task_hub/controllers/task_controller.dart';


class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final taskController = Get.put(TaskController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            onPressed: () => auth.logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: taskController.getAllTasks(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final tasks = snapshot.data!.docs;
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks yet.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Card(
                child: ListTile(
                  title: Text(task['title']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('Status:'),
                          SizedBox(width: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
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
                              style: const TextStyle(
                              color: Colors.white,
                            ),
                            ),
                          ),
                        ],
                      ),
                      Text("Assigned To: ${task['assignedTo']}"),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => taskController.deleteTask(task.id),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context, taskController),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context, TaskController taskController) {
    final title = TextEditingController();
    final description = TextEditingController();
    final assignTo = TextEditingController();

    Get.defaultDialog(
      title: 'Add Task',
      content: Column(
        children: [
          TextField(
            controller: title,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: description,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: assignTo,
            decoration: const InputDecoration(
              labelText: 'Assign To (Email or ID)',
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              taskController.createTask(
                title.text.trim(),
                description.text.trim(),
                assignTo.text.trim(),
              );
              Get.back();
            },
            child: const Text('Create Task'),
          ),
        ],
      ),
    );
  }
}
