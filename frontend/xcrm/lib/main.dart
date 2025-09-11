import 'package:flutter/material.dart';
import 'package:xcrm/app/app.dart';
import 'package:xcrm/data/repository/database_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseRepository().init();
  runApp(const App());
}
