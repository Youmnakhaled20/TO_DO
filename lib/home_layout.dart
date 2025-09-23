import 'package:flutter/material.dart';
import 'package:to_doapp/shared/todo_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class HomeLayout extends StatelessWidget {

  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formKey = GlobalKey<FormState>();

  var titleController = TextEditingController();
  var dateController = TextEditingController();
  var timeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TodoCubit, TodoStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = BlocProvider.of<TodoCubit>(context);

        return Scaffold(
          key: scaffoldKey,
          appBar: AppBar(
            title: Text(cubit.titles[cubit.CurrentIndex]),
          ),
          body: cubit.tasks.isNotEmpty
              ? cubit.Screens[cubit.CurrentIndex]
              : const Center(child: CircularProgressIndicator()),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: cubit.CurrentIndex,
            onTap: (index) {
              cubit.changeNaBar(index);
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Tasks"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.check_box_outlined), label: "Done"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.archive_outlined), label: "Archived")
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              if (!cubit.isBottomSheetShown) {
                titleController.clear();
                dateController.clear();
                timeController.clear();

                scaffoldKey.currentState!
                    .showBottomSheet(
                      (context) =>
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Form(
                          key: formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextFormField(
                                controller: titleController,
                                decoration: const InputDecoration(
                                  labelText: "Task title",
                                  border: OutlineInputBorder(),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Title must not be empty";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),
                              TextFormField(
                                controller: dateController,
                                readOnly: true,
                                decoration: const InputDecoration(
                                  labelText: "Date",
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.calendar_today),
                                ),
                                onTap: () async {
                                  DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime.now(),
                                    lastDate: DateTime(2030),
                                  );
                                  if (pickedDate != null) {
                                    dateController.text =
                                    "${pickedDate.year}-${pickedDate
                                        .month}-${pickedDate.day}";
                                  }
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Date must not be empty";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),
                              TextFormField(
                                controller: timeController,
                                readOnly: true,
                                decoration: const InputDecoration(
                                  labelText: "Time",
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.access_time),
                                ),
                                onTap: () async {
                                  TimeOfDay? pickedTime = await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.now(),
                                  );
                                  if (pickedTime != null) {
                                    timeController.text =
                                        pickedTime.format(context);
                                  }
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Time must not be empty";
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                )
                    .closed
                    .then((value) {
                  cubit.changebottomsheet(Icon(Icons.edit), false); //
                });

                cubit.changebottomsheet(Icon(Icons.add), true); //
              } else {
                if (formKey.currentState!.validate()) {
                  cubit.insertDatabase(
                    title: titleController.text,
                    date: dateController.text,
                    time: timeController.text,
                  );

                  Navigator.pop(context);
                  cubit.changebottomsheet(const Icon(Icons.edit), false); //
                }
              }
            },
            child: cubit.IconFab,
          ),

        );
      },
    );
  }
}
