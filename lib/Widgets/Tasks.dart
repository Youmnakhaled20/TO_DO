import 'package:flutter/material.dart';
import 'package:to_doapp/shared/todo_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Tasks extends StatefulWidget {
  const Tasks({super.key});

  @override
  State<Tasks> createState() => _TasksState();
}

class _TasksState extends State<Tasks> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TodoCubit, TodoStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = TodoCubit.get(context);

        if (cubit.tasks.isEmpty) {
          return const Center(child: Text("No Tasks Yet"));
        }

        return ListView.separated(
          itemBuilder: (context, index) => taskItem(cubit.tasks[index]),
          separatorBuilder: (context, index) => Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 1,
              width: double.infinity,
              color: Colors.purple,
            ),
          ),
          itemCount: cubit.tasks.length,
        );
      },
    );
  }
}

Widget taskItem(Map model) {
  return Padding(
    padding: EdgeInsets.all(12.0),

    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: Colors.purple,
          child: Text(
            "${model["time"]}",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${model["title"]}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 8),
            Text(
              "${model["date"]}",
              style: TextStyle(color: Colors.black54, fontSize: 16),
            ),
          ],
        ),
      ],
    ),
  );
}
