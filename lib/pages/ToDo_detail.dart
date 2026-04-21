import 'package:flutter/material.dart';
import 'package:modul_6/model/ToDo.dart';

class ToDoDetail extends StatelessWidget {
  final Todo todo;

  ToDoDetail(this.todo);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Todo')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(todo.id.toString()),
                ),
                title: Text(
                  todo.title!,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  todo.completed! ? "Completed" : "Not Completed",
                  style: TextStyle(
                    color: todo.completed!
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
                trailing: Icon(
                  todo.completed!
                      ? Icons.check_circle
                      : Icons.cancel,
                  color: todo.completed!
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
