import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/dashboard/presentation/screens/widgets/task_tile_widget.dart';
import 'package:mini_taskhub/features/dashboard/presentation/task_controller.dart';

import '../../../../../app_theme.dart';

class TasksListWidget extends ConsumerWidget {
  const TasksListWidget({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final taskController = ref.watch(tasksStreamProvider);
    final isDeleting = ref.watch(
      taskControllerProvider.select((s) => s.isTaskDeleting),
    );
    return taskController.when(
      data: (tasks) {
        if (tasks.isEmpty) {
          return Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0,vertical: 50),
                child: Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'No Tasks Yet. Tap "+" to add task',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.apply(color: ref.watch(themeProvider)==ThemeMode.light ? Colors.black87 : Colors.white),
                  ),
                ),
              ),
            ],
          );
        }
        if (isDeleting) {
          return Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              const CircularProgressIndicator(),
              Text(
                'Task Deleting...,',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          );
        }
        return ListView.builder(
          itemCount: tasks.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return TaskTileWidget(
              onTap: () {},
              task: tasks[index],
              onChanged: (v) {},
            );
          },
        );
      },
      error: (e, s) {
        return Text('Error');
      },
      loading: () => CircularProgressIndicator(),
    );
  }
}
