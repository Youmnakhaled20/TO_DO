import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite/sqflite.dart';

import '../Widgets/Archived.dart';
import '../Widgets/Done.dart';
import '../Widgets/Tasks.dart';

part 'todo_state.dart';

class TodoCubit extends Cubit<TodoStates> {
  TodoCubit() : super(TodoInitial());

  static TodoCubit get(BuildContext context) => BlocProvider.of(context);

  Icon IconFab = const Icon(Icons.edit);
  bool isBottomSheetShown = false;
  int CurrentIndex = 0;

  late Database database;


  List<Map> tasks = [];
  List<Map> doneTasks = [];
  List<Map> archivedTasks = [];

  List<Widget> Screens = [
    const Tasks(),
    const Done(),
    const Archived(),
  ];

  List<String> titles = ["New Tasks", "Done Tasks", "Archived Tasks"];

  void changeNaBar(int index) {
    CurrentIndex = index;
    emit(Changebottomsheet());
  }

  void changebottomsheet(Icon icon, bool isshowsheet) {
    IconFab = icon;
    isBottomSheetShown = isshowsheet;
    emit(Changebottomsheet());
  }

  void createDatabase() async {
    openDatabase(
      'todo.db',
      version: 1,
      onCreate: (db, version) {
        db.execute(
          "CREATE TABLE tasks(id INTEGER PRIMARY KEY, title TEXT, date TEXT, time TEXT, status TEXT)",
        ).then((value) {
          print("Table Created");
        }).catchError((error) {
          print("Error Creating Table: $error");
        });
      },
      onOpen: (db) {
        print("Database Opened");
        getFromDatabase(db: db);
      },
    ).then((value) {
      database = value;
      emit(TodoCreateDatabaseState());
    });
  }

  void insertDatabase({
    required String title,
    required String date,
    required String time,
  }) async {
    await database.transaction((txn) {
      return txn.rawInsert(
        "INSERT INTO tasks(title, date, time, status) VALUES('$title', '$date', '$time', 'new')",
      ).then((value) {
        print("$value inserted successfully");
        emit(TodoInsertDatabaseState());
        getFromDatabase(db: database);
      }).catchError((error) {
        print("Error when Inserting New Record: $error");
      });
    });
  }

  void getFromDatabase({required Database db}) {
    db.rawQuery('SELECT * FROM tasks').then((value) {
      tasks = [];
      doneTasks = [];
      archivedTasks = [];

      for (var element in value) {
        if (element['status'] == 'new') {
          tasks.add(element);
        } else if (element['status'] == 'done') {
          doneTasks.add(element);
        } else if (element['status'] == 'archived') {
          archivedTasks.add(element);
        }
      }

      emit(TodoGetDatabaseState());
    });
  }

  void updateTaskStatus({required int id, required String status}) async {
    await database.rawUpdate(
      'UPDATE tasks SET status = ? WHERE id = ?',
      [status, id],
    );
    getFromDatabase(db: database);
    emit(TodoGetDatabaseState());
  }
  void deleteTask({required int id}) async {
    await database.rawDelete('DELETE FROM tasks WHERE id = ?', [id]);
    getFromDatabase(db: database);
    emit(TodoGetDatabaseState());
  }

}
