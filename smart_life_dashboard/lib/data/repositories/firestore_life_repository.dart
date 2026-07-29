import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/dashboard_summary.dart';
import '../../domain/entities/life_task.dart';
import '../../domain/repositories/life_repository.dart';

class FirestoreLifeRepository implements LifeRepository {
  FirestoreLifeRepository(this._firestore, this.userId);

  final FirebaseFirestore _firestore;
  final String userId;

  CollectionReference<Map<String, dynamic>> get _tasks =>
      _firestore.collection('users').doc(userId).collection('tasks');

  @override
  Future<List<LifeTask>> loadTasks() async {
    final snapshot = await _tasks.orderBy('order').limit(50).get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return LifeTask(
        id: doc.id,
        title: data['title'] as String,
        dueAt: (data['dueAt'] as Timestamp).toDate(),
        priority: TaskPriority.values.byName(data['priority'] as String),
        category: data['category'] as String,
        isComplete: data['isComplete'] as bool? ?? false,
        subtasks: List<String>.from(data['subtasks'] as List? ?? const []),
        recurrence: data['recurrence'] as String?,
      );
    }).toList();
  }

  @override
  Future<void> saveTask(LifeTask task) => _tasks.doc(task.id).set({
        'title': task.title,
        'dueAt': Timestamp.fromDate(task.dueAt),
        'priority': task.priority.name,
        'category': task.category,
        'isComplete': task.isComplete,
        'subtasks': task.subtasks,
        'recurrence': task.recurrence,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

  @override
  Future<void> deleteTask(String id) => _tasks.doc(id).delete();

  @override
  Future<void> reorderTasks(int oldIndex, int newIndex) async {
    final reordered = await loadTasks();
    if (newIndex > oldIndex) newIndex -= 1;
    reordered.insert(newIndex, reordered.removeAt(oldIndex));
    final batch = _firestore.batch();
    for (var index = 0; index < reordered.length; index++) {
      batch.update(_tasks.doc(reordered[index].id), {'order': index});
    }
    await batch.commit();
  }

  @override
  Future<DashboardSummary> loadDashboard() async {
    final tasks = await loadTasks();
    return DashboardSummary(
      topPriority: tasks.isEmpty ? 'Plan your day' : tasks.first.title,
      tasks: tasks,
      habitProgress: 0,
      waterGlasses: 0,
      budgetRemaining: 0,
      mood: 'Ready',
      productivity: 0,
    );
  }
}
