import 'package:dz35/model/todo_model.dart';

class TodoService {
  final List<TodoModel> _todos = [];

  Future<List<TodoModel>> loadTodos() async {
    await Future.delayed(Duration(milliseconds: 500));
    return _todos;
  }

  Future<void> addTodo(String title) async {
    await Future.delayed(Duration(milliseconds: 500));
    if (title.isEmpty) {
      throw Exception('Title cant be empty');
    }
    _todos.add(TodoModel(id: DateTime.now().toString(), title: title));
  }
}
