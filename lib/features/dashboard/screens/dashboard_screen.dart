import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';
import 'package:mini_taskhub/features/dashboard/screens/widgets/add_tast_bottomSheet.dart';
import 'package:mini_taskhub/features/dashboard/screens/widgets/task_list_widget.dart';
import 'package:mini_taskhub/utils/snackbar_service.dart';

import '../../../app/app_theme.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final user = ref.read(authControllerProvider).value;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hii, ${user!.user!.name}",
              style: Theme.of(context).textTheme.titleLarge?.apply(
                color: Colors.white,
                fontWeightDelta: 3,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            style: IconButton.styleFrom(elevation: 50),
            onPressed: () async {
              ref.read(themeProvider.notifier).toggleTheme();
            },
            icon: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                ref.watch(themeProvider) == ThemeMode.dark
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
            ),
          ),
          IconButton(
            style: IconButton.styleFrom(elevation: 50),
            onPressed: () async {
              try {
                await ref.read(authControllerProvider.notifier).logOut();
                SnackBarService.showCustomSnackBar(
                  context,
                  "Logout successful",
                );
              } catch (e) {
                SnackBarService.showCustomSnackBar(
                  context,
                  e.toString(),
                  isError: true,
                );
              }
            },
            icon: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.logout_outlined, color: Colors.redAccent),
            ),
          ),
        ],
      ),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "My Task",
                  style: Theme.of(context).textTheme.headlineMedium?.apply(
                    color: ref.watch(themeProvider) == ThemeMode.light
                        ? Colors.black87
                        : Colors.white,
                    fontWeightDelta: 3,
                  ),
                ),
              ),
            ],
          ),
          const TasksListWidget(),
        ],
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
        child: Icon(Icons.add),
      ),
    );
  }
}
