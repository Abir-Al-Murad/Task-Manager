import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/data/models/task_model.dart';
import 'package:taskmanager/data/models/task_status_count_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';
import 'package:taskmanager/ui/controllers/auth_controller.dart';
import 'package:taskmanager/ui/controllers/new_task_list_controller.dart';
import 'package:taskmanager/ui/screens/add_new_task_screen.dart';
import 'package:taskmanager/widgets/Task_Card.dart';
import 'package:taskmanager/widgets/centered_circular_progress_indicator.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';
import 'package:taskmanager/widgets/task_count_summary.dart';

class NewTaskListScreen extends StatefulWidget {
  const NewTaskListScreen({super.key});
  static String name = '/new-task-list-screen';
  @override
  State<NewTaskListScreen> createState() => _NewTaskListScreenState();
}

class _NewTaskListScreenState extends State<NewTaskListScreen> {
  bool _getTaskStatusCountInProgress = true;
  List<TaskStatusCountModel> _taskStatusCountList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // er mane age 1bar ui ta build hote dao tarpor function call koro..na hole hoy ki j .... build function build houar agei amra setstate diye ui rebuild korte boli , jeta error dibe
      Get.find<NewTaskListController>().getNewTaskList();
      _getTaskStatusCountList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            const SizedBox(height: 16),
            SizedBox(
              height: 120,
              child: Visibility(
                visible: _getTaskStatusCountInProgress == false,
                replacement: CenteredCircularProgressIndicator(),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return TaskCountSummaryCard(
                      title: _taskStatusCountList[index].id,
                      count: _taskStatusCountList[index].count,
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 4),
                  itemCount: _taskStatusCountList.length,
                ),
              ),
            ),
            Expanded(
              child: GetBuilder<NewTaskListController>(
                builder: (controller) {
                  return Visibility(
                    visible: controller.inProgress == false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ListView.builder(
                      // primary: false,
                      // shrinkWrap: true,
                      // physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.newTaskList.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          taskType: TaskType.tNew,
                          taskModel: controller.newTaskList[index],
                          onStatusUpadate: () {
                            Get.find<NewTaskListController>().getNewTaskList();
                            _getTaskStatusCountList();
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onTapAddNewTaskButton,
        child: Icon(Icons.add),
      ),
    );
  }


  void _onTapAddNewTaskButton() {
    // Navigator.pushNamed(context, AddNewTaskScreen.name);
    Get.toNamed(AddNewTaskScreen.name);
  }

  Future<void> _getTaskStatusCountList() async {
    print('Getting TaskStatusCountList');
    setState(() {
      _getTaskStatusCountInProgress = true;
    });
    final token = AuthController.accessToken;
    if (token == null) {
      if (mounted) {
        NetworkCaller.onUnAuthorize();
      }
      return;
    }
    NetworkResponse response = await NetworkCaller.getRequest(
      url: Urls.getTaskStatusCountListUrl,
    );
    if (response.isSuccess) {
      print('success');
      //Model e list akare nibo
      List<TaskStatusCountModel> list = [];
      for (Map<String, dynamic> jsonData in response.body!['data']) {
        list.add(TaskStatusCountModel.formJson(jsonData));
      }
      _taskStatusCountList = list;
    } else {
      showSnackBarMessage(context, response.errorMessage!);
    }
    print('ok');
    _getTaskStatusCountInProgress = false;
    setState(() {});
  }
}
