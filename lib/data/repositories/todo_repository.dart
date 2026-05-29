import 'package:hive/hive.dart';
import '../models/todo_model.dart';
import '../local/hive_service.dart';

class TodoRepository {
  final Box<TodoModel> _box = Hive.box<TodoModel>(HiveService.todoBox);

  List<TodoModel> getTodos() {
    return _box.values.toList();
  }

  Future<void> addTodo(TodoModel todo) async {
    await _box.put(todo.id, todo);
  }

  Future<void> deleteTodo(String id) async {
    await _box.delete(id);
  }

  Future<void> updateTodo(TodoModel todo) async {
    await todo.save();
  }
}
