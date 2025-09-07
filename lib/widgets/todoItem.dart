import 'package:flutter/material.dart';
import 'package:myapp/constants/colors.dart';
import 'package:myapp/model/todo.dart';

class TodoItem extends StatelessWidget {
  final ToDo todo; 
  final dynamic onTodoChanged;
  final dynamic onDeleteItem;
  const TodoItem({super.key, required this.todo, required this.onDeleteItem, required this.onTodoChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      child: ListTile(
        onTap: () {
          onTodoChanged(todo);
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        tileColor: Colors.white,
        leading: todo.isDone ? Icon(Icons.check_box) : Icon(Icons.check_box_outline_blank),
        title: Text(
          todo.todoText!,
          style: TextStyle(
            color: tdBlack,
            fontSize: 16,
            decoration: todo.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        trailing: Container(
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            color: tdRed,
            borderRadius: BorderRadius.circular(10)
          ),
          child: IconButton(
            onPressed: () {
              onDeleteItem(todo.id);
            }, 
            color: Colors.white,
            icon: Icon(Icons.delete),
            iconSize: 18,
          ),
        ),
      )
    );
  }
}