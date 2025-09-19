import 'package:flutter/material.dart';
import 'package:to_doapp/home_layout.dart';
class Tasks extends StatefulWidget {
  const Tasks({super.key});

  @override
  State<Tasks> createState() => _TasksState();
}
class _TasksState extends State<Tasks> {
  List<Map> tasks = [];
  void initState() {
    super.initState();
    loadTasks();
  }
  void loadTasks() async {
    final data = await getDataFromDatabase();
    setState(() {
      tasks = data;
    });
  }
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: ListTile(
            leading:CircleAvatar(
              radius: 30,
              child:Text("${tasks[index]['time']}") ,
            ),
            title: Text(tasks[index]['title']),
            subtitle: Text(
              " ${tasks[index]['date']}",
            ),
          ),
        );
      },
    );

  }
}
