import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/progress_task_list_controller.dart';
import 'package:taskmanager/widgets/Task_Card.dart';
import 'package:taskmanager/widgets/centered_circular_progress_indicator.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';

class ProgressTaskListScreen extends StatelessWidget {
  const ProgressTaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProgressTaskListController controller =
    Get.put(ProgressTaskListController());

    // Call API after UI is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getProgressTaskList();
    });

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GetBuilder<ProgressTaskListController>(
        builder: (controller) {
          if (controller.inProgress) {
            return const CenteredCircularProgressIndicator();
          }

          if (controller.errorMessage != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              showSnackBarMessage(context, controller.errorMessage!);
            });
          }

          return ListView.builder(
            itemCount: controller.progressTaskList.length,
            itemBuilder: (context, index) {
              return TaskCard(
                taskType: TaskType.progress,
                taskModel: controller.progressTaskList[index],
                onStatusUpadate: () {
                  controller.getProgressTaskList();
                },
              );
            },
          );
        },
      ),
    );
  }
}
