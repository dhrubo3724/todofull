import 'package:flutter/material.dart';

import '../entities/todo.dart';

class TodoItem extends StatelessWidget {
  const TodoItem({
    super.key,
    required this.todo,
    required this.onIconButtonPressed,
  });

  final Todo todo;
  final VoidCallback onIconButtonPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      surfaceTintColor: _getTntColor(todo.isDone),
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        title: Text(
          todo.title,
          style: TextStyle(
            decoration: _getTextDecoration(todo.isDone),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(todo.description), Text(todo.time.toString())],
        ),
        trailing: _buildIconButton(todo.isDone),
      ),
    );
  }

  Widget _buildIconButton(bool isDone) {
    return GestureDetector(
      onTap: onIconButtonPressed,
      child: CircleAvatar(child: Icon(_getIcon(!todo.isDone))),
    );
  }

  IconData _getIcon(bool isDone) {
    return isDone ? Icons.check : Icons.clear;
  }

  TextDecoration? _getTextDecoration(bool isDone) {
    return isDone ? TextDecoration.lineThrough : null;
  }

  Color? _getTntColor(bool isdDone) {
    return isdDone ? Colors.green : null;
  }
}
