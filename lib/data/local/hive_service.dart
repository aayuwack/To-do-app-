import 'package:hive_flutter/hive_flutter.dart';
import '../models/todo_model.dart';
import '../models/category_model.dart';

class HiveService {
  static const String todoBox = 'todoBox';
  static const String categoryBox = 'categoryBox';

  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(TodoModelAdapter());
    Hive.registerAdapter(CategoryModelAdapter());

    // Clear and recreate boxes to handle schema changes
    try {
      if (Hive.isBoxOpen(todoBox)) {
        await Hive.box<TodoModel>(todoBox).compact();
      }
      if (Hive.isBoxOpen(categoryBox)) {
        await Hive.box<CategoryModel>(categoryBox).compact();
      }
    } catch (e) {
      // If there are corrupted boxes, delete them
      try {
        await Hive.deleteBoxFromDisk(todoBox);
      } catch (_) {}
      try {
        await Hive.deleteBoxFromDisk(categoryBox);
      } catch (_) {}
    }

    await Hive.openBox<TodoModel>(todoBox);
    await Hive.openBox<CategoryModel>(categoryBox);
  }

  // Todo Methods
  static Future<List<TodoModel>> getAllTodos() async {
    final box = Hive.box<TodoModel>(todoBox);
    return box.values.toList();
  }

  static Future<void> saveTodo(TodoModel todo) async {
    final box = Hive.box<TodoModel>(todoBox);
    await box.put(todo.id, todo);
  }

  static Future<void> deleteTodo(String id) async {
    final box = Hive.box<TodoModel>(todoBox);
    await box.delete(id);
  }

  static Future<TodoModel?> getTodoById(String id) async {
    final box = Hive.box<TodoModel>(todoBox);
    return box.get(id);
  }

  // Category Methods
  static Future<List<CategoryModel>> getAllCategories() async {
    final box = Hive.box<CategoryModel>(categoryBox);
    return box.values.toList();
  }

  static Future<void> saveCategory(CategoryModel category) async {
    final box = Hive.box<CategoryModel>(categoryBox);
    await box.put(category.id, category);
  }

  static Future<void> deleteCategory(String id) async {
    final box = Hive.box<CategoryModel>(categoryBox);
    await box.delete(id);
  }

  static Future<CategoryModel?> getCategoryById(String id) async {
    final box = Hive.box<CategoryModel>(categoryBox);
    return box.get(id);
  }
}
