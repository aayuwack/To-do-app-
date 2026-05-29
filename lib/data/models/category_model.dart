import 'package:hive/hive.dart';

part 'category_model.g.dart';

@HiveType(typeId: 1)
class CategoryModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String color; // Hex color code

  @HiveField(3)
  String icon; // Icon name

  CategoryModel({
    required this.id,
    required this.name,
    this.color = '#FF5722',
    this.icon = 'category',
  });

  @override
  String toString() => 'CategoryModel(id: $id, name: $name, color: $color)';
}
