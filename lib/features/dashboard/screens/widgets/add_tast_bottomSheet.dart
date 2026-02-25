import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/dashboard/task_controller.dart';
import 'package:mini_taskhub/features/dashboard/task_model.dart';
import 'package:mini_taskhub/utils/snackbar_service.dart';
import 'package:mini_taskhub/utils/validators.dart';

import '../../../../app/app_theme.dart';
import '../../../auth/screens/widgets/text_form_field_widget.dart';

class AddTaskBottomSheet extends ConsumerStatefulWidget {
  const AddTaskBottomSheet({super.key, this.task});
  final TaskModel? task;
  @override
  ConsumerState<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends ConsumerState<AddTaskBottomSheet> {
  late TextEditingController taskNameController;
  late GlobalKey<FormState> _formKey;

  @override
  void initState() {
    taskNameController = TextEditingController();
    taskNameController.text = widget.task?.title ?? '';
    _formKey = GlobalKey<FormState>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    final isAdding = ref.watch(
      taskControllerProvider.select((s) => s.isTaskAdding),
    );
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: 24.0,
            right: 24,
            top: 24,
            bottom: bottom + 24,
          ),
          child: isAdding
              ? Center(
                  child: Column(
                    children: [
                      CircularProgressIndicator(),
                      Text(
                        "Task saving...",
                        style: TextStyle(
                          color: ref.watch(themeProvider) == ThemeMode.light
                              ? Colors.black87
                              : Colors.white,
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.task == null ? "Add New Task" : 'Edit Task',
                          style: Theme.of(context).textTheme.titleLarge?.apply(
                            fontWeightDelta: 2,
                            color: ref.watch(themeProvider) == ThemeMode.light
                                ? Colors.black87
                                : Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Form(
                      key: _formKey,
                      child: TextFormFieldWidget(
                        validator: (val) {
                          return TValidator.validateEmptyText('Task Name', val);
                        },
                        prefixIcon: Icons.task_alt,
                        controller: taskNameController,
                        label: "Task Name",
                      ),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () async {
                        await _handleSaveTask();
                      },
                      child: Text("Save Task"),
                    ),
                  ],
                ),
        ),
      ),
    );
  }


Future<void> _handleSaveTask() async {
  try {
    if (!_formKey.currentState!.validate()) return;
    await ref
        .read(taskControllerProvider.notifier)
        .saveTask(
      title: taskNameController.text,
      previousTask: widget.task,
    );
    if (!mounted) return;
    SnackBarService.showCustomSnackBar(
      context,
      'Task added successful',
    );
    Navigator.pop(context);
  } catch (e) {
    if (!mounted) return;
    SnackBarService.showCustomSnackBar(
      context,
      e.toString(),
      isError: true,
    );
  }
}
}
