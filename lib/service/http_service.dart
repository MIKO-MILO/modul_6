import 'dart:convert';
import 'dart:io';
import 'package:modul_6/model/ToDo.dart';
import 'package:http/http.dart' as http;

class HttpService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/todos';

  Future<List<Todo>> getToDo() async {
  final uri = 'https://jsonplaceholder.typicode.com/todos';

  final result = await http.get(Uri.parse(uri));

  print("STATUS: ${result.statusCode}");

  if (result.statusCode == 200) {
    final List<dynamic> jsonResponse = jsonDecode(result.body);

    return jsonResponse
        .map((e) => Todo.fromJson(e as Map<String, dynamic>))
        .toList();
  } else {
    print("Fail: ${result.statusCode}");
    return [];
  }
}
}
