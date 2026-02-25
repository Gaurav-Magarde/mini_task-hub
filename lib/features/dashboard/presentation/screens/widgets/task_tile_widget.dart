import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/dashboard/presentation/screens/widgets/add_tast_bottomSheet.dart';
import 'package:mini_taskhub/features/dashboard/presentation/task_controller.dart';
import 'package:mini_taskhub/features/dashboard/task_model.dart';

import '../../../../../utils.dart';

class TaskTileWidget extends ConsumerWidget {
  const TaskTileWidget({
    super.key,
    required this.task,
    required this.onTap,
    required this.onChanged,
  });
  final TaskModel task;
  final GestureTapCallback onTap;
  final Function(bool?) onChanged;
  @override
  Widget build(BuildContext context, ref) {
    final key = Key(task.id);
    return Dismissible(
      key: key,
      direction: DismissDirection.startToEnd,
      onDismissed: (direction) async {
        try{
          await ref.read(taskControllerProvider.notifier).deleteTask(id: task.id);
          if(!context.mounted) return;
          SnackBarService.showCustomSnackBar(context, 'Task deleted successful');
        }catch(e){
          SnackBarService.showCustomSnackBar(context, e.toString(),isError: true);
        }
      },
      background: Container(
        decoration: BoxDecoration(
          border: Border(),
          borderRadius: BorderRadius.circular(8),
          color: Colors.redAccent,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Icon(Icons.delete_sharp, color: Colors.white),
            SizedBox(width: 16),
            Text(
              "Delete task",
              style: Theme.of(context).textTheme.titleSmall?.apply(
                color: Colors.white,
                fontWeightDelta: 2,
              ),
            ),
          ],
        ),
      ),
      child: Card(
        elevation: 2,
        color: Colors.white,
        child: ListTile( 
          trailing: InkWell(
            onTap: () async {
              try{
               await ref.read(taskControllerProvider.notifier).deleteTask(
                    id: task.id);
               if(!context.mounted) return;
               SnackBarService.showCustomSnackBar(context, 'Task deleted successful');

              }catch(e){
                if(!context.mounted) return;

                SnackBarService.showCustomSnackBar(context, e.toString(),isError: true);
              }
            },
            child: Icon(Icons.delete_outline,color: Colors.redAccent,),),
          contentPadding: EdgeInsets.symmetric(horizontal: 4),
          leading: Checkbox(
            shape: CircleBorder(),
            value: task.isCompleted,
            onChanged: (val) async {
              try{
               await ref
                    .read(taskControllerProvider.notifier)
                    .toggleCompleted(task: task);
              }catch(e){
                SnackBarService.showCustomSnackBar(context, e.toString());

              }
            },
            activeColor: Colors.green,
          ),
          title: Text(
            task.title,
            style: Theme.of(context).textTheme.titleMedium?.apply(
              decoration: task.isCompleted
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
              color: task.isCompleted ? Colors.grey : Colors.black,
            ),
          ),
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (c) {
                return AddTaskBottomSheet(task: task);
              },
            );
          },
          
        ),
      ),
    );
  }
}
