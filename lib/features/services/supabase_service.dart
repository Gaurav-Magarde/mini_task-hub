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
   final response =  await instance.auth.signUp(password: password,email: email);
    return response.user;
   }

  Future<User?> loginWithEmailAndPassword({required String email,required String password}) async{
   final response =  await instance.auth.signInWithPassword(password: password,email: email);
    return response.user;
  }


  Future<void> signOut() async{
    await instance.auth.signOut();
  }

  Future<void> saveUser({required UserModel user}) async{
   await instance.from(usersTable).insert({idColumn:user.id,userNameColumn:user.name,emailColumn:user.email});
  }


  Future<void> saveTask({required TaskModel task}) async{
    await instance.from(tasksTable).insert(task.toMap());
  }

  Future<UserModel?> getUser({required String userId}) async {
    try{
      final res = await instance.from(usersTable).select().eq(idColumn, userId);
      if (res.isEmpty) return null;
      final user = UserModel.fromMap(map: res.first);
      return user;
    }catch(e){
      print(e);
    }
  }

  Future<List<TaskModel>> getUsersTask({required String userId}) async {
    try{
      final res = await instance.from(tasksTable).select().eq(userIdColumnTask, userId);
      if (res.isEmpty) return [];
      final tasks = res.map((taskMap){return TaskModel.fromMap(map: taskMap);}).toList();
      return tasks;
    }catch(e){
      print(e);
    }
    return [];
  }
}