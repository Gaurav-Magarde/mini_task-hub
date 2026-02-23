import 'package:flutter/material.dart';
import 'package:mini_taskhub/features/dashboard/presentation/screens/widgets/add_tast_bottomSheet.dart';
import 'package:mini_taskhub/features/dashboard/presentation/screens/widgets/task_tile_widget.dart';
import 'package:mini_taskhub/features/dashboard/task_model.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hii, Gaurav Magarde",
              style: Theme.of(context).textTheme.titleLarge?.apply(
                color: Colors.grey,
                fontWeightDelta: 3,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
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

            ListView.builder(
              itemCount: 7,
      shrinkWrap: true,
              itemBuilder: (context, index) {
                return TaskTileWidget(
                  onTap: () {},
                  task: TaskModel(
                    userId: 'dfghjkl',
                    id: '123',
                    createdAt: DateTime.now().toIso8601String(),
                    isCompleted: true,
                    title: 'Do Internship',
                  ),
                  onChanged: (v) {},
                );
              },
            ),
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
