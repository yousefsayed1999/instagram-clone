import 'package:flutter/material.dart';
import 'package:instagram/pages/home.dart';

void main() {
  ErrorWidget.builder = (FlutterErrorDetails flutterErrorDetails) {
    return const Center(
      child: CircularProgressIndicator(
        color: Colors.white,
      ),
    );
  };
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram Clone',
      debugShowCheckedModeBanner: false,
     // themeMode: ThemeMode.system,
      darkTheme: ThemeData.dark(),
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}
