import 'package:flutter/material.dart';
import 'package:to_doapp/home_layout.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_doapp/observe.dart';
import 'package:to_doapp/shared/todo_cubit.dart';
void main() {
  Bloc.observer=MyBlocObserver();
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    
    return BlocProvider(
      create: (context) => TodoCubit()..createDatabase(),
   child:MaterialApp(
      
      debugShowCheckedModeBanner: false,
    home: HomeLayout(),
    ),
    );
  }
}
