import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // GET TASKS
  Stream<QuerySnapshot> getTasksStream() {
    final userId = _auth.currentUser?.uid;
    return _firestore
        .collection('tasks')
        .where('userId', isEqualTo: userId)
        .snapshots();
  }

  // ADD TASK
  Future<void> addTask(String title, String description, String category,
      String priority, DateTime? deadline) {
    final userId = _auth.currentUser?.uid;
    return _firestore.collection('tasks').add({
      'userId': userId,
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'deadline': deadline,
      'isCompleted': false,
      'createdAt': Timestamp.now(),
    });
  }

  // UPDATE TASK (mark as complete)
  Future<void> updateTaskCompletion(String docId, bool isCompleted) {
    return _firestore.collection('tasks').doc(docId).update({
      'isCompleted': isCompleted,
    });
  }

  // DELETE TASK
  Future<void> deleteTask(String docId) {
    return _firestore.collection('tasks').doc(docId).delete();
  }
}
