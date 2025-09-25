part of 'todo_cubit.dart';
abstract class TodoStates {}
class TodoInitial extends TodoStates {}
class Changebottomsheet extends TodoStates {}
class TodoCreateDatabaseState extends TodoStates {}
class TodoInsertDatabaseState extends TodoStates {}
class TodoGetDatabaseState extends TodoStates {}
