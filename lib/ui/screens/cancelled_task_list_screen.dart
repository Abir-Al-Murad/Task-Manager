import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:taskmanager/ui/controllers/cancelled_task_list_controller.dart';
import 'package:taskmanager/widgets/Task_Card.dart';

class CancelledTaskListScreen extends StatefulWidget {
  const CancelledTaskListScreen({super.key});

  @override
  State<CancelledTaskListScreen> createState() => _CancelledTaskListScreenState();
}

class _CancelledTaskListScreenState extends State<CancelledTaskListScreen> {
  final CancelledTaskController _controller = Get.find<CancelledTaskController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.getCancelledTaskList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CancelledTaskController>(
      builder: (ctl) {
        if (ctl.inProgress) {
          return const Center(child: CircularProgressIndicator());
        }
        if (ctl.errorMessage != null) {
          return Center(child: Text(ctl.errorMessage!));
        }
        return ListView.builder(
          itemCount: ctl.cancelledTaskList.length,
          itemBuilder: (context, index) {
            return TaskCard(
              taskType: TaskType.cancelled,
              taskModel: ctl.cancelledTaskList[index],
              onStatusUpadate: ctl.getCancelledTaskList,
            );
          },
        );
      },
    );
  }
}
