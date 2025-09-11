import 'package:flutter/material.dart';
import 'package:xcrm/presentation/pages/login_page.dart';
import 'package:xcrm/presentation/styles/colors.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 4, 230, 34),
          brightness: Brightness.dark,
        ),
        appBarTheme: AppBarTheme(centerTitle: true),
      ),
      home: LoginPage(),
    );
  }
}
