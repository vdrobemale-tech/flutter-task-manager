import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String collection = 'tasks';

  // Get all tasks for current user (real-time stream)
  Stream<List<TaskModel>> getTasks(String userId) {
    return _db
        .collection(collection)
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TaskModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Add task
  Future<void> addTask(TaskModel task) async {
    await _db.collection(collection).add(task.toMap());
  }

  // Update task
  Future<void> updateTask(TaskModel task) async {
    await _db.collection(collection).doc(task.id).update(task.toMap());
  }

  // Delete task
  Future<void> deleteTask(String taskId) async {
    await _db.collection(collection).doc(taskId).delete();
  }

  // Toggle complete/incomplete
  Future<void> toggleComplete(TaskModel task) async {
    await _db.collection(collection).doc(task.id).update({
      'isCompleted': !task.isCompleted,
    });
  }
}