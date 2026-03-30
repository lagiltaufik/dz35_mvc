import 'package:dz35/model/todo_model.dart';
import 'package:dz35/service/error_handler.dart';
import 'package:dz35/service/todo_service.dart';

class TodoController {
  final TodoService _service = TodoService();

  Future<List<TodoModel>> load() async {
    try {
      return await _service.loadTodos();
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<void> add(String title) async {
    try {
      await _service.addTodo(title);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }
}
