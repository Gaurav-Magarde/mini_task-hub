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


  Future<void> signOut({required String email,required String password}) async{
    await instance.auth.signOut();
  }

  Future<void> saveUser({required String email,required String name,required String id,}) async{
   await instance.from(usersTable).insert({idColumn:id,userNameColumn:name,emailColumn:email});
  }


  Future<void> saveTask({required TaskModel task}) async{
    await instance.from(usersTable).insert(task.toMap());
  }

  Future<UserModel?> getUser({required String userId}) async {
    final res =  await instance.from(usersTable).select();
  }
}