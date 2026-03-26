import 'package:flutter/material.dart';
import 'screens/todo_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: Color.fromARGB(255, 236, 113, 154), // rosado fuerte
          secondary: Color(0xFFF8BBD0), // rosado suave
        ),
      ),
      home: TodoScreen(),
    );
  }
}