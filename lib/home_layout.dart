import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:to_doapp/Widgets/Archived.dart';
import 'package:to_doapp/Widgets/Done.dart';
import 'Widgets/Tasks.dart';

late Database database;
var scaffoldkey = GlobalKey<ScaffoldState>();
var formKey = GlobalKey<FormState>();
class Home_layout extends StatefulWidget {
  Home_layout({super.key});
  @override
  State<Home_layout> createState() => _Home_layoutState();
}

class _Home_layoutState extends State<Home_layout> {
  int currentindex = 0;

  bool isBottomSheetShown = false;
  IconData fabIcon = Icons.edit;
  var titleController = TextEditingController();
  var dateController = TextEditingController();
  var timeController = TextEditingController();
  @override
  void initState() {
    super.initState();
    CreateDatabase();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
      Tasks(),
      Done(),
      Archived(),
    ];
    List<String> titles = ["New Tasks", "Tasks Done", "Archived"];

    return Scaffold(
      key: scaffoldkey,
      appBar: AppBar(
        title: Text(titles[currentindex]),
        backgroundColor: Colors.blueAccent,
      ),
      body: screens[currentindex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentindex,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Tasks"),
          BottomNavigationBarItem(
              icon: Icon(Icons.check_box_outlined), label: "Done"),
          BottomNavigationBarItem(
              icon: Icon(Icons.archive_outlined), label: "Archived"),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(fabIcon),
        onPressed: () {
          if (isBottomSheetShown) {
            if (formKey.currentState!.validate()) {
              insertToDatabase(
                title: titleController.text,
                date: dateController.text,
                time: timeController.text,
              );

              titleController.clear();
              dateController.clear();
              timeController.clear();
              Navigator.pop(context);
              setState(() {
                isBottomSheetShown = false;
                fabIcon = Icons.edit;
              });
            }
          } else {
            scaffoldkey.currentState!
                .showBottomSheet((context) {
              return Form(
                key: formKey,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: titleController,
                        decoration: InputDecoration(
                          labelText: 'Title',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                        value!.isEmpty ? "Title is required" : null,
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: dateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: 'Date',
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.calendar_today),
                        ),
                        validator: (value) =>
                        value!.isEmpty ? "Date is required" : null,
                        onTap: () async {
                          FocusScope.of(context).requestFocus(FocusNode());

                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );

                          if (pickedDate != null) {
                            String formattedDate =
                                "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                            setState(() {
                              dateController.text = formattedDate;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: timeController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: 'Time',
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.access_time),
                        ),
                        validator: (value) =>
                        value!.isEmpty ? "Time is required" : null,
                        onTap: () async {
                          FocusScope.of(context).requestFocus(FocusNode());

                          TimeOfDay? pickedTime = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );

                          if (pickedTime != null) {
                            String formattedTime =
                                "${pickedTime.hour.toString().padLeft(2, '0')}:${pickedTime.minute.toString().padLeft(2, '0')}";
                            setState(() {
                              timeController.text = formattedTime;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            })
                .closed.then((_) {
              setState(() {
                isBottomSheetShown = false;
                fabIcon = Icons.edit;
              });
            });

            setState(() {
              isBottomSheetShown = true;
              fabIcon = Icons.add;
            });
          }
        },
      ),
    );
  }
}

void CreateDatabase() async {
  database = await openDatabase(
    'todo.db',
    version: 1,
    onCreate: (db, version) {
      db
          .execute(
          "CREATE TABLE tasks (id INTEGER PRIMARY KEY, title TEXT, date TEXT, time TEXT, status TEXT)")
          .then((value) {
        print(" Database and Table Created");
      }).catchError((error) {
        print(" Error when creating table: $error");
      });
    },
    onOpen: (db) {
      print(" Database opened");
    },
  );
}

void insertToDatabase({
  required String title,
  required String date,
  required String time,
}) async {
  await database.transaction((txn) async {
    return await txn
        .rawInsert(
      "INSERT INTO tasks(title, date, time, status) VALUES('$title','$date','$time','new')",
    )
        .then((value) {
      print(" Task inserted successfully with ID $value");
      getDataFromDatabase();
    }).catchError((error) {
      print("Error when inserting task: $error");
    });
  });
}

Future<List<Map>> getDataFromDatabase() async {
  return await database.rawQuery("SELECT * FROM tasks");
}
