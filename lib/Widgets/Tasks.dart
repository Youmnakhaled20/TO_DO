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
        List<Map> filteredTasks = [];
        if (cubit.CurrentIndex == 0) {
          filteredTasks =
              cubit.tasks.where((task) => task['status'] == 'new').toList();
        } else if (cubit.CurrentIndex == 1) {
          filteredTasks =
              cubit.doneTasks.where((task) => task['status'] == 'done').toList();
        } else {
          filteredTasks = cubit.archivedTasks
              .where((task) => task['status'] == 'archived')
              .toList();
        }

        if (filteredTasks.isEmpty) {
          return const Center(child: Text("No Tasks Yet"));
        }

        return ListView.separated(
          itemBuilder: (context, index) =>
              taskItem(filteredTasks[index], cubit),
          separatorBuilder: (context, index) => Divider(color: Colors.purple),
          itemCount: filteredTasks.length,
        );
      },
    );
  }
}

Widget taskItem(Map model, TodoCubit cubit) {
  return Dismissible(
    key: Key(model['id'].toString()),
    direction: DismissDirection.endToStart,
    onDismissed: (direction) {
      cubit.deleteTask(id: model['id']);
    },
    background: Container(
      color: Colors.red,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: const Icon(Icons.delete, color: Colors.white),
    ),
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.purple,
            child: Text("${model["time"]}", style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${model["title"]}",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                const SizedBox(height: 8),
                Text("${model["date"]}",
                    style: const TextStyle(color: Colors.black54, fontSize: 16)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.archive),
            onPressed: () {
              cubit.updateTaskStatus(id: model['id'], status: 'archived');
            },
          ),
          IconButton(
            icon: const Icon(Icons.check_box_outlined),
            color: Colors.green,
            onPressed: () {
              cubit.updateTaskStatus(id: model['id'], status: 'done');
            },
          ),
        ],
      ),
    ),
  );
}

