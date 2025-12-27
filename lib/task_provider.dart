import 'package:flutter/material.dart';
import 'task.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> tasks = [];

  void addTask(String title) {
    tasks.add(Task(title:title));
    notifyListeners();
  }

  void editTask(Task task, String newTitle) {
    task.title = newTitle;
    notifyListeners();
  }

  void toggleTask(Task task) {
    task.isDone = !task.isDone;
    notifyListeners();
  }

  void deleteTask(Task task) {
    tasks.remove(task);
    notifyListeners();
  }

  int get totalTasks => tasks.length;

  int get completedTasks =>
      tasks.where((task) => task.isDone).length;
}
