import 'package:flutter/material.dart';
import 'package:food_rest/ui/entities/todo.dart';

class AddTodoScreen extends StatefulWidget {
  AddTodoScreen({super.key, required this.onAdd});

  final Function(Todo) onAdd;

  @override
  State<AddTodoScreen> createState() => _AddTodoScreenState();
}

class _AddTodoScreenState extends State<AddTodoScreen> {
  final TextEditingController _titleTEController = TextEditingController();

  final TextEditingController _descriptionTEController =
      TextEditingController();
  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add New Todo')),
      body: Padding(
        padding: EdgeInsets.all(15.0),
        child: Form(
          key: _fromKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleTEController,
                decoration: InputDecoration(
                  labelText: 'Add Title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return 'Enter your Title';
                  }
                  return null;
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: _descriptionTEController,
                decoration: InputDecoration(
                  labelText: 'Add Description',
                  labelStyle: TextStyle(fontSize: 8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                maxLength: 200,
                validator: (String? value) {
                  if (value?.isEmpty ?? true) {
                    return 'Enter your Description';
                  }
                  return null;
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Todo todo = Todo(
                    _titleTEController.text.trim(),
                    _descriptionTEController.text.trim(),
                    DateTime.now(),
                  );
                  widget.onAdd(todo);
                  if (_fromKey.currentState!.validate()) {
                    Navigator.pop(context);
                  }
                },
                child: Text('Add'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleTEController.dispose();
    _descriptionTEController.dispose();
    super.dispose();
  }
}

class FromState {}
