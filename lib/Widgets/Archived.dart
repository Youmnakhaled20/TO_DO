import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_doapp/Widgets/Tasks.dart';
import 'package:to_doapp/shared/todo_cubit.dart';

class Archived extends StatelessWidget {
  const Archived({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TodoCubit, TodoStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = TodoCubit.get(context);

        if (cubit.archivedTasks.isEmpty) {
          return const Center(child: Text("No Archived Tasks Yet"));
        }

        return ListView.separated(
          itemBuilder: (context, index) =>
              taskItem(cubit.archivedTasks[index], cubit),
          separatorBuilder: (context, index) => const Divider(color: Colors.grey),
          itemCount: cubit.archivedTasks.length,
        );
      },
    );
  }
}
