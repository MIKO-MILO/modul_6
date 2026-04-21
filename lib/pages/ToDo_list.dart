import 'package:flutter/material.dart';
import 'package:modul_6/service/http_service.dart';
import 'package:modul_6/pages/ToDo_detail.dart';

class ToDoList extends StatefulWidget {
  @override
  _ToDoListState createState() => _ToDoListState();
}

class _ToDoListState extends State<ToDoList> {
  int TodoCount = 0;
  List todosList = [];
  late HttpService service;

  Future initialize() async {
    todosList = [];
    TodoCount = 0;

    print(todosList);
    setState(() {
      TodoCount = todosList.length;
      todosList = todosList;
    });
  }

  @override
  void initState() {
    super.initState();
    service = HttpService();
    loadData();
  }

  void loadData() async {
    final data = await service.getToDo();

    setState(() {
      todosList = data;
      TodoCount = data.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo List ($TodoCount)')),
      body: todosList.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: TodoCount,
              itemBuilder: (context, int posistion) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),

                    // 🔵 ID jadi avatar
                    leading: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        todosList[posistion].id.toString(),
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // 📝 Title
                    title: Text(
                      todosList[posistion].title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        decoration: todosList[posistion].completed
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),

                    // 📌 Status
                    subtitle: Text(
                      todosList[posistion].completed
                          ? "Completed"
                          : "Not Completed",
                      style: TextStyle(
                        color: todosList[posistion].completed
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    // ✅ Icon status
                    trailing: Icon(
                      todosList[posistion].completed
                          ? Icons.check_circle
                          : Icons.cancel,
                      color: todosList[posistion].completed
                          ? Colors.green
                          : Colors.red,
                    ),

                    onTap: () {
                      MaterialPageRoute route = MaterialPageRoute(
                        builder: (_) => ToDoDetail(todosList[posistion]),
                      );
                      Navigator.push(context, route);
                    },
                  ),
                );
              },
            ),
    );
  }
}
