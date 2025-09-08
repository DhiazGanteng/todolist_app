import 'package:get/get.dart';
import '../models/todo_model.dart';

class TodoController extends GetxController {
  var todos = <TodoModel>[].obs;

  void addTodo(String title, String description, String category) {
    todos.add(TodoModel(title: title, description: description, category: category));
  }
  


  void toggleTodoStatus(int index) {
    todos[index].isDone = !todos[index].isDone;
    todos.refresh();
  
  }


  List<TodoModel> get completedTodos =>
      todos.where((todo) => todo.isDone).toList();

  List<TodoModel> get pendingTodos =>
      todos.where((todo) => !todo.isDone).toList();
}
