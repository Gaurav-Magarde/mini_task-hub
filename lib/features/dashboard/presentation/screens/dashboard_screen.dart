import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';
import 'package:mini_taskhub/features/dashboard/presentation/screens/widgets/add_tast_bottomSheet.dart';
import 'package:mini_taskhub/features/dashboard/presentation/screens/widgets/task_tile_widget.dart';
import 'package:mini_taskhub/features/dashboard/presentation/task_controller.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context,ref) {
    final user = ref.read(authControllerProvider).value;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hii, ${user!.user!.name}",
              style: Theme.of(context).textTheme.titleLarge?.apply(
                color: Colors.grey,
                fontWeightDelta: 3,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(authControllerProvider.notifier).logOut();
            },
            icon: Icon(Icons.logout_outlined),
            color: Colors.redAccent,
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "My Task",
                    style: Theme.of(context).textTheme.headlineMedium?.apply(
                      color: Colors.lightBlue,
                      fontWeightDelta: 3,
                    ),
                  ),
                ),
              ],
            ),

           const TasksListWidget(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (c) {
              return AddTaskBottomSheet();
            },
          );
        },
        foregroundColor: Colors.white,
        backgroundColor: Colors.blueAccent,
        child: Icon(Icons.add_task_outlined),
      ),
    );
  }
}

class TasksListWidget extends ConsumerWidget {
  const TasksListWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context,ref) {
    final taskController = ref.watch(taskControllerProvider);
    return taskController.when(data: (tasks){
      if(tasks.isEmpty){
        return Text('Np Tasks Yet ');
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
    }, error: (e,s){return Text('Error');}, loading: ()=>CircularProgressIndicator());

  }
}
