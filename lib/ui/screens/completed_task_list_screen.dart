import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:taskmanager/ui/controllers/completed_task_list_controller.dart';
import 'package:taskmanager/widgets/Task_Card.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';


class CompletedTaskListScreen extends StatefulWidget {
  const CompletedTaskListScreen({super.key});

  @override
  State<CompletedTaskListScreen> createState() => _CompletedTaskListScreenState();
}

class _CompletedTaskListScreenState extends State<CompletedTaskListScreen> {
  final CompletedTaskListController _controller = Get.find<CompletedTaskListController>();

  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((_){
      _controller.getCompletedTaskList();

    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GetBuilder<CompletedTaskListController>(
        builder: (cntrler) {
          if (cntrler.inProgress) {
            return const Center(child: CircularProgressIndicator());
          }
          if (cntrler.errorMessage != null) {
            showSnackBarMessage(context, _controller.errorMessage!);
            return Center(child: Text("Something Wrong"),);
          }
          return ListView.builder(
                itemCount: cntrler.completedTaskList.length,
                itemBuilder: (context, index) {
                  return TaskCard(taskType: TaskType.completed,taskModel: cntrler.completedTaskList[index], onStatusUpadate: () {
                    cntrler.getCompletedTaskList();
                  },);
                }
            );

        }
      ),
    );

  }

}
