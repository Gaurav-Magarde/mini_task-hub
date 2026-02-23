import 'package:flutter/material.dart';
import 'package:mini_taskhub/features/dashboard/task_model.dart';

class TaskTileWidget extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final key = Key(task.id);
    return Dismissible(
      key: key,
      direction: DismissDirection.startToEnd,
      onDismissed: (direction) {

      },
      background: Container(
        decoration: BoxDecoration(
          border: Border(),
          borderRadius: BorderRadius.circular(8),
          color: Colors.redAccent
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Icon(Icons.delete_sharp,color: Colors.white,),
            SizedBox(width: 16,)
,            Text("Delete task",style: Theme.of(context).textTheme.titleSmall?.apply(color: Colors.white,fontWeightDelta: 2),)
          ],
        ),
      ),
      child: Card(
        elevation: 2,
        color: Colors.white,
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 4),
          leading: Checkbox(
            shape: CircleBorder(),
            value: task.isCompleted,
            onChanged: onChanged,
            activeColor: Colors.green,
          ),
          title: Text(
            task.title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
