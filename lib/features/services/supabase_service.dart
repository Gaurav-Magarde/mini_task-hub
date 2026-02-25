import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/user_model.dart';
import 'package:mini_taskhub/features/dashboard/task_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabaseServiceProvider = Provider((ref){
  return SupabaseService();
});
class SupabaseService{

  SupabaseService();

  static const String usersTable = 'users';
  static const String tasksTable = 'tasks';
  static const String idColumn = 'id';
  static const String userIdColumnTask = 'user_id';
  static const String createdAtColumn = 'created_at';
  static const String emailColumn = 'email';
  static const String taskTitleColumn = 'title';
  static const String userNameColumn = 'name';
  static const bool isCompletedColumn = false;


  final SupabaseClient instance = Supabase.instance.client;

  Future<User?> signUpWithEmailAndPassword({required String email,required String password}) async{
    try{
      final response = await instance.auth.signUp(
          password: password, email: email);
      return response.user;
    }catch(e){
      throw Exception(_getErrorMessage(e));
    }
}

  Future<User?> loginWithEmailAndPassword({required String email,required String password}) async{
    try{
      final response = await instance.auth.signInWithPassword(
          password: password, email: email);
      return response.user;
    }catch(e){
        throw Exception(_getErrorMessage(e));
    }
  }


  Future<void> signOut() async{
    try{
      await instance.auth.signOut();
    }catch(e){
      throw Exception(_getErrorMessage(e));
    }
  }

  Future<void> saveUser({required UserModel user}) async{
    try{
      await instance.from(usersTable).insert({
        idColumn: user.id,
        userNameColumn: user.name,
        emailColumn: user.email
      });
    }catch(e){
      throw Exception(_getErrorMessage(e));
    }
  }


  Future<void> createTask({required TaskModel task}) async{
    try{
      await instance.from(tasksTable).insert(task.toMap());
    }catch(e){
      throw Exception(_getErrorMessage(e));
    }
  }
  Future<void> updateTask({required TaskModel task}) async{
    try{
      await instance.from(tasksTable).update(task.toMap()).eq(
          idColumn, task.id);
    }catch(e){
      throw Exception(_getErrorMessage(e));
    }
  }

 Future<void> deleteTask({required String taskId}) async{
   try{
     await instance.from(tasksTable).delete().eq(idColumn, taskId);
   }catch(e){
     throw Exception(_getErrorMessage(e));
   }
  }

  Future<UserModel?> getUser({required String userId}) async {
    try{
      final res = await instance.from(usersTable).select().eq(idColumn, userId);
      if (res.isEmpty) return null;
      final user = UserModel.fromMap(map: res.first);
      return user;
    }catch(e){
      throw Exception(_getErrorMessage(e));
    }
  }

  Future<List<TaskModel>> getUsersTask({required String userId}) async {
    try{
      final res = await instance.from(tasksTable).select().eq(userIdColumnTask, userId);
      if (res.isEmpty) return [];
      final tasks = res.map((taskMap){return TaskModel.fromMap(map: taskMap);}).toList();
      return tasks;
    }catch(e){
      throw Exception(_getErrorMessage(e));
    }
  }
  Stream<List<Map<String,dynamic>>> getUsersTaskStream({required String userId}) {
    try{
      return instance.from(tasksTable).stream(primaryKey: [idColumn]).eq(userIdColumnTask, userId);

    }catch(e){
      throw Exception(_getErrorMessage(e));
    }}
}

String _getErrorMessage(Object e) {
  if (e is AuthException) {
    if (e.message.contains('Invalid login')) {
      return 'Incorrect email or password.';
    }
    if (e.message.contains('already registered')) {
      return 'Email already in use.';
    }
    if (e.message.contains('at least 6 characters')) {
      return 'Password must be at least 6 characters.';
    }
  }
    return 'Something went wrong.please try again later';
}