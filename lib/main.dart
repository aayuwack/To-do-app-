import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_app/app/todo_app.dart';
import 'package:to_do_app/data/local/hive_service.dart';
import 'package:to_do_app/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();
  await NotificationService.init();

  runApp(const ProviderScope(child: TodoApp()));
}
