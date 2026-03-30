import 'package:dz35/controller/todo_controller.dart';
import 'package:dz35/model/todo_model.dart';
import 'package:flutter/material.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key, required TodoController controller})
    : _controller = controller;
  final TodoController _controller;

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  late final TextEditingController _textController;

  List<TodoModel> _todos = [];
  String? _error;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _textController = TextEditingController();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _loadTodos() async {
    try {
      final todos = await widget._controller.load();
      setState(() {
        _todos = todos;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    }
  }

  Future<void> _addTodods() async {
    try {
      await widget._controller.add(_textController.text);
      _textController.clear();
      await _loadTodos();
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const .all(16),
        child: Column(
          children: [
            TextField(
              controller: _textController,
              decoration: const InputDecoration(labelText: "Добавь задание"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                _addTodods();
              },
              child: Text("Добавить"),
            ),
            const SizedBox(height: 10),
            if (_error != null)
              Text(_error!, style: TextStyle(color: Colors.red)),
            Expanded(
              child: ListView.builder(
                itemCount: _todos.length,
                itemBuilder: (context, index) {
                  final item = _todos[index];
                  return ListTile(title: Text(item.title));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
