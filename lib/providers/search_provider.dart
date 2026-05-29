import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_app/providers/todo_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final filteredTodosProvider = Provider((ref) {
  final todos = ref.watch(todoProvider);
  final searchQuery = ref.watch(searchQueryProvider);

  if (searchQuery.isEmpty) {
    return todos;
  }

  return todos
      .where(
        (todo) =>
            todo.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
            todo.description.toLowerCase().contains(searchQuery.toLowerCase()),
      )
      .toList();
});

final todosByCategoryProvider = Provider.family<List, String?>((
  ref,
  categoryId,
) {
  final todos = ref.watch(todoProvider);

  if (categoryId == null) {
    return todos.where((todo) => todo.categoryId == null).toList();
  }

  return todos.where((todo) => todo.categoryId == categoryId).toList();
});

final completedTodosProvider = Provider((ref) {
  final todos = ref.watch(todoProvider);
  return todos.where((todo) => todo.isCompleted).toList();
});

final activeTodosProvider = Provider((ref) {
  final todos = ref.watch(todoProvider);
  return todos.where((todo) => !todo.isCompleted).toList();
});
