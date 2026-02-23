import 'package:flutter/material.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/widgets/text_form_field_widget.dart';

class AddTaskBottomSheet extends StatefulWidget {
  const AddTaskBottomSheet({super.key});

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  late TextEditingController taskNameController;

  @override
  void initState() {
    taskNameController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 24.0,
          right: 24,
          top: 24,
          bottom: bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Add New Task",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.apply(fontWeightDelta: 2),
                ),
              ],
            ),
            SizedBox(height: 16),
            TextFormFieldWidget(
              prefixIcon: Icons.task_alt,
              controller: taskNameController,
              label: "Task Name",
            ),
            SizedBox(height: 16),
            ElevatedButton(onPressed: () {}, child: Text("Save Task")),
          ],
        ),
      ),
    );
  }
}
