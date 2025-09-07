class ToDo {
  int? id;
  String? todoText;
  bool isDone;

  ToDo({
    required this.id,
    required this.todoText,
    this.isDone = false,
  });

  static List<ToDo> todoList() {
    return [
      ToDo(id: 1, todoText: "Excercise",),
      ToDo(id: 2, todoText: "Cooking",),
      ToDo(id: 3, todoText: "Eating",),
      ToDo(id: 4, todoText: "Coding", isDone: true),
      ToDo(id: 5, todoText: "Sleeping", isDone: true),
    ];
  }
}