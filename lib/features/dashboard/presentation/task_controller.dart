import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';
import 'package:mini_taskhub/features/dashboard/task_model.dart';
import 'package:mini_taskhub/features/services/supabase_service.dart';

final taskControllerProvider =
    NotifierProvider<TaskController, TaskScreenState>(() => TaskController());

class TaskController extends Notifier<TaskScreenState> {
  @override
  TaskScreenState build() {
    return TaskScreenState(isTaskAdding: false, isTaskDeleting: false);
  }

  Future<void> saveTask({
    required String title,
    required TaskModel? previousTask,
  }) async {
    try {
      final isDeleting = state.isTaskAdding;
      if(isDeleting) return;
      state = state.copyWith(isTaskAdding: true);
      if (previousTask == null) {
        final createdAt = DateTime.now().toIso8601String();
        final userId = ref.read(authControllerProvider).value!.user!.id;
        final taskId = DateTime.now().toString();
        final task = TaskModel(
          isCompleted: false,
          userId: userId,
          title: title,
          createdAt: createdAt,
          id: taskId,
        );
        await ref.read(supabaseServiceProvider).createTask(task: task);
      } else {
        final task = TaskModel(
          isCompleted: false,
          userId: previousTask.userId,
          title: title,
          createdAt: previousTask.createdAt,
          id: previousTask.id,
        );
        await ref.read(supabaseServiceProvider).updateTask(task: task);
      }
    } catch (e) {
      rethrow;
    }finally{
      state = state.copyWith(isTaskAdding: false);
    }
  }

  Future<void> deleteTask({required String id}) async {
    try {
      final isDeleting = state.isTaskDeleting;
      if(isDeleting) return;
      state = state.copyWith(isTaskDeleting: true);
      await ref.read(supabaseServiceProvider).deleteTask(taskId: id);
      ref.invalidate(tasksStreamProvider);
    } catch (e) {
      rethrow;
    }finally{
      state = state.copyWith(isTaskDeleting: false);

    }
  }

  Future<void> toggleCompleted({required TaskModel task}) async {
    try {
      final toggledTask = TaskModel(
        isCompleted: !task.isCompleted,
        userId: task.userId,
        title: task.title,
        createdAt: task.createdAt,
        id: task.id,
      );
      await ref.read(supabaseServiceProvider).updateTask(task: toggledTask);
    } catch (e) {
      rethrow;
    }
  }
}

final tasksStreamProvider = StreamProvider<List<TaskModel>>((ref) {
  final userId = ref.read(authControllerProvider).value!.user!.id;
  final rawStream = ref
      .watch(supabaseServiceProvider)
      .getUsersTaskStream(userId: userId);
  return rawStream.map((listOfMaps) {
    return listOfMaps.map((map) => TaskModel.fromMap(map: map)).toList();
  });
});

class TaskScreenState {
  final bool isTaskAdding;
  final bool isTaskDeleting;

  const TaskScreenState({
    required this.isTaskAdding,
    required this.isTaskDeleting,
  });
  TaskScreenState copyWith({bool? isTaskAdding, bool? isTaskDeleting}) {
    return TaskScreenState(
      isTaskAdding: isTaskAdding ?? this.isTaskAdding,
      isTaskDeleting: isTaskDeleting ?? this.isTaskDeleting,
    );
  }
}
