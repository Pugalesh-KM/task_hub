import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TaskController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getAllTasks() {
    return _firestore
        .collection('tasks')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot> getTasksForEmployee(String email) {
    return _firestore
        .collection('tasks')
        .where('assignedTo', isEqualTo: email)
        .snapshots();
  }


  Future<void> createTask(String title, String description, String assignedTo) async {
    try {
      await _firestore.collection('tasks').add({
        'title': title,
        'description': description,
        'assignedTo': assignedTo,
        'status': 'Pending',
        'createdAt': FieldValue.serverTimestamp(),
      });
      Get.snackbar('Success', 'Task created successfully');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> updateTaskStatus(String taskId, String newStatus) async {
    try {
      await _firestore.collection('tasks').doc(taskId).update({
        'status': newStatus,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      Get.snackbar('Updated', 'Task status changed to $newStatus');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> updateTask(String taskId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('tasks').doc(taskId).update(data);
      Get.snackbar('Success', 'Task updated successfully');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await _firestore.collection('tasks').doc(taskId).delete();
      Get.snackbar('Deleted', 'Task removed successfully');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
