import 'package:flutter/material.dart';
import 'package:taskmanager/data/models/task_model.dart';
import 'package:taskmanager/data/models/task_status_count_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';
import 'package:taskmanager/ui/controllers/auth_controller.dart';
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
  bool _getNewTaskInProgress = true;
  bool _getTaskStatusCountInProgress = true;
  List<TaskModel> _newtaskList = [];
  List<TaskStatusCountModel> _taskStatusCountList = [];


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){  // er mane age 1bar ui ta build hote dao tarpor function call koro..na hole hoy ki j .... build function build houar agei amra setstate diye ui rebuild korte boli , jeta error dibe
      _getNewTaskList();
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
                    return TaskCountSummaryCard(title: _taskStatusCountList[index].id, count: _taskStatusCountList[index].count);
                  },
                  separatorBuilder: (context, index) => const SizedBox(width: 4),
                  itemCount: _taskStatusCountList.length,
                ),
              ),
            ),
            Expanded(
              child: Visibility(
                visible:  _getNewTaskInProgress == false,
                replacement:  CenteredCircularProgressIndicator(),
                child: ListView.builder(
                  // primary: false,
                  // shrinkWrap: true,
                  // physics: NeverScrollableScrollPhysics(),
                  itemCount: _newtaskList.length,
                  itemBuilder: (context, index) {
                    return TaskCard(taskType: TaskType.tNew,taskModel: _newtaskList[index],onStatusUpadate: (){
                      _getNewTaskList();
                      _getTaskStatusCountList();
                    },);
                  },
                ),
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

  Future<void> _getNewTaskList()async{
    print('Here');
    setState(() {
      _getNewTaskInProgress = true;
    });
    final token = AuthController.accessToken;
    if(token == null) {
      if(mounted) {
        NetworkCaller.onUnAuthorize();
      }
      return;
    }
    NetworkResponse response = await NetworkCaller.getRequest(url: Urls.getNewTaskUrl);
    if(response.isSuccess){
      print('success');
      //Model e list akare nibo
      List<TaskModel> list = [];
      for(Map<String,dynamic> jsonData in response.body!['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _newtaskList = list;
      print(_newtaskList);
    }else{
      if(mounted){  // jodi ei screen thake taholei ami ei context e eta ami show korabo
        showSnackBarMessage(context, response.errorMessage!);

      }
    }
    print('ok');
    _getNewTaskInProgress = false;
    if(mounted){
      setState(() {

      });
    }


  }
  void _onTapAddNewTaskButton(){
    Navigator.pushNamed(context, AddNewTaskScreen.name);
  }
  Future<void> _getTaskStatusCountList()async{
    print('Getting TaskStatusCountList');
    setState(() {
      _getTaskStatusCountInProgress = true;
    });
    final token = AuthController.accessToken;
    if(token == null) {
      if(mounted) {
        NetworkCaller.onUnAuthorize();
      }
      return;
    }
    NetworkResponse response = await NetworkCaller.getRequest(url: Urls.getTaskStatusCountListUrl);
    if(response.isSuccess){
      print('success');
      //Model e list akare nibo
      List<TaskStatusCountModel> list = [];
      for(Map<String,dynamic> jsonData in response.body!['data']){
        list.add(TaskStatusCountModel.formJson(jsonData));
      }
      _taskStatusCountList = list;
      print(_newtaskList);
    }else{
      showSnackBarMessage(context, response.errorMessage!);
    }
    print('ok');
    _getTaskStatusCountInProgress = false;
    setState(() {

    });

  }

}
