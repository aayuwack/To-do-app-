import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:to_do_app/data/models/category_model.dart';
import 'package:to_do_app/data/local/hive_service.dart';

final categoryProvider =
    StateNotifierProvider<CategoryNotifier, List<CategoryModel>>((ref) {
      return CategoryNotifier();
    });

class CategoryNotifier extends StateNotifier<List<CategoryModel>> {
  CategoryNotifier() : super([]) {
    _loadCategories();
    _initializeDefaultCategories();
  }

  Future<void> _loadCategories() async {
    final categories = await HiveService.getAllCategories();
    state = categories;
  }

  Future<void> _initializeDefaultCategories() async {
    if (state.isEmpty) {
      final defaultCategories = [
        CategoryModel(
          id: const Uuid().v4(),
          name: 'Work',
          color: '#FF5722',
          icon: 'work',
        ),
        CategoryModel(
          id: const Uuid().v4(),
          name: 'Personal',
          color: '#4CAF50',
          icon: 'person',
        ),
        CategoryModel(
          id: const Uuid().v4(),
          name: 'Shopping',
          color: '#2196F3',
          icon: 'shopping',
        ),
        CategoryModel(
          id: const Uuid().v4(),
          name: 'Health',
          color: '#FF9800',
          icon: 'health',
        ),
      ];

      for (var category in defaultCategories) {
        await addCategory(category);
      }
    }
  }

  Future<void> addCategory(CategoryModel category) async {
    await HiveService.saveCategory(category);
    state = await HiveService.getAllCategories();
  }

  Future<void> deleteCategory(String id) async {
    await HiveService.deleteCategory(id);
    state = await HiveService.getAllCategories();
  }

  Future<void> updateCategory(CategoryModel category) async {
    await HiveService.saveCategory(category);
    state = await HiveService.getAllCategories();
  }
}
