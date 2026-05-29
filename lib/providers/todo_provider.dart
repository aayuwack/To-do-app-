import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../data/models/todo_model.dart';
import '../data/repositories/todo_repository.dart';

final todoProvider = StateNotifierProvider<TodoNotifier, List<TodoModel>>(
  (ref) => TodoNotifier(),
);

class TodoNotifier extends StateNotifier<List<TodoModel>> {
  TodoNotifier() : super([]) {
    loadTodos();
  }

  final TodoRepository _repository = TodoRepository();

  void loadTodos() {
    state = _repository.getTodos();
  }

  Future<void> addTodo(String title, String description) async {
    final todo = TodoModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );

    await _repository.addTodo(todo);

    loadTodos();
  }

  Future<void> deleteTodo(String id) async {
    await _repository.deleteTodo(id);

    loadTodos();
  }

  Future<void> toggleTodo(TodoModel todo) async {
    todo.isCompleted = !todo.isCompleted;

    await _repository.updateTodo(todo);

    loadTodos();
  }
}
