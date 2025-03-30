import 'package:flutter/material.dart';
import 'package:food_rest/ui/entities/todo.dart';
import 'package:food_rest/ui/screens/undone_todo.dart';

import 'add_todo_screen.dart';
import 'all_todo.dart';
import 'done_todo.dart';

class TodoHome extends StatefulWidget {
  const TodoHome({super.key});

  @override
  State<TodoHome> createState() => _TodoHomeState();
}

class _TodoHomeState extends State<TodoHome>
    with SingleTickerProviderStateMixin {
  final List<Todo> _todoList = [];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(title: Text('Todo List'), bottom: _buildTabBar()),
        body: TabBarView(
          children: [
            AllTodo(
              onDelete: _deleteTodo,
              onStatusChange: _toggleTodo,
              todoList: _todoList,
            ),
            DoneTodo(
              onDelete: _deleteTodo,
              onStatusChange: _toggleTodo,
              todoList: _todoList.where((item) => item.isDone == true).toList(),
            ),
            UnDoneTodo(
              onDelete: _deleteTodo,
              onStatusChange: _toggleTodo,
              todoList:
                  _todoList.where((item) => item.isDone == false).toList(),
            ),
          ],
        ),

        floatingActionButton: buildAddNewFAB(context),
      ),
    );
  }

  FloatingActionButton buildAddNewFAB(BuildContext context) {
    return FloatingActionButton.extended(
      tooltip: 'add new note',
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddTodoScreen(onAdd: _addNewTodo),
          ),
        );
      },
      label: Text('Add New'),
      icon: Icon(Icons.add),
    );
  }

  TabBar _buildTabBar() {
    return TabBar(
      tabs: [Tab(text: 'All'), Tab(text: 'Done'), Tab(text: 'UnDone')],
    );
  }

  void _addNewTodo(Todo todo) {
    _todoList.add(todo);
    if (mounted) {
      setState(() {});
    }
  }

  void _deleteTodo(int index) {
    _todoList.removeAt(index);
    if (mounted) {
      setState(() {});
    }
  }

  void _toggleTodo(int index) {
    _todoList[index].isDone = !_todoList[index].isDone;
    if (mounted) {
      setState(() {});
    }
  }
}
