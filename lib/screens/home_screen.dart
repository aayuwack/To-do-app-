import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_app/utils/extensions.dart';
import 'package:gap/gap.dart';
import 'package:to_do_app/widgets/display_white_text.dart';
import 'package:to_do_app/widgets/add_todo_dialog.dart';
import 'package:to_do_app/widgets/todo_tile.dart';
import 'package:to_do_app/widgets/animation_widgets.dart';
import 'package:to_do_app/providers/todo_provider.dart';
import 'package:to_do_app/providers/theme_provider.dart';
import 'package:to_do_app/providers/search_provider.dart';
import 'package:to_do_app/providers/category_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late TextEditingController _searchController;
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final deviceSize = context.deviceSize;
    final isDarkMode = ref.watch(themeModeProvider);
    final filteredTodos = ref.watch(filteredTodosProvider);
    final categories = ref.watch(categoryProvider);

    return Scaffold(
      backgroundColor: colors.surface,
      body: CustomScrollView(
        slivers: [
          // App Bar with Dark Mode Toggle
          SliverAppBar(
            expandedHeight: deviceSize.height * 0.25,
            floating: false,
            pinned: true,
            backgroundColor: colors.primary,
            elevation: 0,
            actions: [
              IconButton(
                icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: () {
                  ref.read(themeModeProvider.notifier).toggleTheme();
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: DisplayWhiteText(
                text: 'MY TODO LIST',
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              centerTitle: true,
              background: Container(
                color: colors.primary,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DisplayWhiteText(text: 'Today', fontSize: 16),
                    const Gap(8),
                    DisplayWhiteText(text: _getTodayDate(), fontSize: 14),
                  ],
                ),
              ),
            ),
          ),
          // Search Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SlideInAnimation(
                child: TextField(
                  controller: _searchController,
                  onChanged: (query) {
                    ref.read(searchQueryProvider.notifier).state = query;
                  },
                  decoration: InputDecoration(
                    hintText: 'Search todos...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              ref.read(searchQueryProvider.notifier).state = '';
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Category Filter Chips
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: _selectedCategory == null,
                      onSelected: (_) {
                        setState(() => _selectedCategory = null);
                      },
                    ),
                    const Gap(8),
                    ...categories.map(
                      (category) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(category.name),
                          selected: _selectedCategory == category.id,
                          onSelected: (_) {
                            setState(() => _selectedCategory = category.id);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: const Gap(16)),
          // Todos List
          filteredTodos.isEmpty
              ? SliverFillRemaining(
                  child: EmptyStateLottie(
                    message: _searchController.text.isEmpty
                        ? 'No Todos Yet'
                        : 'No todos match your search',
                  ),
                )
              : SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final todo = filteredTodos[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: SlideInAnimation(
                          offset: const Offset(50, 0),
                          child: TodoTile(
                            todo: todo,
                            onDelete: () {
                              ref
                                  .read(todoProvider.notifier)
                                  .deleteTodo(todo.id);
                            },
                            onToggle: () {
                              ref.read(todoProvider.notifier).toggleTodo(todo);
                            },
                          ),
                        ),
                      );
                    }, childCount: filteredTodos.length),
                  ),
                ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(context: context, builder: (_) => const AddTodoDialog());
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  String _getTodayDate() {
    final now = DateTime.now();
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }
}
