import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';
import '../services/storage_service.dart';

class TaskProvider extends ChangeNotifier {
  final _storage = StorageService();
  final _uuid = const Uuid();

  List<Task> _tasks = [];
  bool _isLoading = true;

  List<Task> get pendingTasks => _tasks.where((t) => !t.isDone).toList();
  List<Task> get doneTasks => _tasks.where((t) => t.isDone).toList();
  bool get isLoading => _isLoading;

  Future<void> init() async {
    _tasks = await _storage.loadTasks();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTask(String title, {String description = ''}) async {
    final task = Task(
      id: _uuid.v4(),
      title: title.trim(),
      description: description.trim(),
      createdAt: DateTime.now(),
    );
    _tasks.insert(0, task);
    notifyListeners();
    await _storage.saveTasks(_tasks);
  }

  Future<void> toggleTask(String id) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(isDone: !_tasks[index].isDone);
    notifyListeners();
    await _storage.saveTasks(_tasks);
  }

  Future<void> editTask(String id, String newTitle, {String description = ''}) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(
      title: newTitle.trim(),
      description: description.trim(),
    );
    notifyListeners();
    await _storage.saveTasks(_tasks);
  }

  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
    await _storage.saveTasks(_tasks);
  }
}
