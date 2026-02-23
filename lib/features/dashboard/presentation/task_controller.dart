import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';
import 'package:mini_taskhub/features/dashboard/task_model.dart';
import 'package:mini_taskhub/features/services/supabase_service.dart';

final taskControllerProvider = AsyncNotifierProvider<TaskController,List<TaskModel>>(()=>TaskController());

class TaskController extends AsyncNotifier<List<TaskModel>>{
  @override
  Future<List<TaskModel>> build() async{
    final user = ref.read(authControllerProvider).value;
    if(user ==null || user.user==null) return [];
    final tasks = ref.read(supabaseServiceProvider).getUsersTask(userId: user.user!.id);
    return tasks;
  }

  Future<void> saveTask({required String title,required String? id,})async {
    final taskId = id??DateTime.now().toString();
    final createdAt = DateTime.now().toIso8601String();
    final userId = ref.read(authControllerProvider).value!.user!.id;
    final task = TaskModel(isCompleted: false, userId: userId, title: title, createdAt: createdAt, id: taskId);
    ref.read(supabaseServiceProvider).saveTask(task: task);
  }
}
