import 'package:flutter/material.dart';
import 'package:food_rest/ui/screens/todo_list.dart';

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  get inputDecorationTheme => null;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TodoHome(), theme: _lightThemeData());
  }

  ThemeData _lightThemeData() {
    return ThemeData(
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          fixedSize: Size.fromWidth(double.maxFinite),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.grey),
        fillColor: Colors.white,
        border: OutlineInputBorder(borderSide: BorderSide.none),
      ),
    );
  }
}
