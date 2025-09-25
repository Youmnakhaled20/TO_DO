import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_doapp/Widgets/Tasks.dart';
import 'package:to_doapp/shared/todo_cubit.dart';

class Done extends StatelessWidget {
  const Done({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TodoCubit, TodoStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = TodoCubit.get(context);

        if (cubit.doneTasks.isEmpty) {
          return const Center(child: Text("No Done Tasks Yet"));
        }

        return ListView.separated(
          itemBuilder: (context, index) =>
              taskItem(cubit.doneTasks[index], cubit),
          separatorBuilder: (context, index) => const Divider(color: Colors.green),
          itemCount: cubit.doneTasks.length,
        );
      },
    );
  }
}
