import 'package:flutter/material.dart';
import 'package:taskmanager/data/models/task_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';
import 'package:taskmanager/widgets/Task_Card.dart';
import 'package:taskmanager/widgets/centered_circular_progress_indicator.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';

class ProgressTaskListScreen extends StatefulWidget {
  const ProgressTaskListScreen({super.key});

  @override
  State<ProgressTaskListScreen> createState() => _ProgressTaskListScreenState();
}

class _ProgressTaskListScreenState extends State<ProgressTaskListScreen> {
  bool _getProgressTaskInProgress = false;
  List<TaskModel> _progresstaskList = [];
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      _getProgressTaskList();

    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Visibility(
        visible: _getProgressTaskInProgress == false,
        replacement: CenteredCircularProgressIndicator(),
        child: ListView.builder(
          itemCount: _progresstaskList.length,
          itemBuilder: (context, index) {
            return TaskCard(taskType: TaskType.progress,taskModel: _progresstaskList[index], onStatusUpadate: () { _getProgressTaskList(); },);
          },
        ),
      ),
    );
  }
  Future<void> _getProgressTaskList()async{
    setState(() {
      _getProgressTaskInProgress = true;
    });
    NetworkResponse response = await NetworkCaller.getRequest(url: Urls.getProgressTaskUrl);
    if(response.isSuccess){
      print('success');
      //Model e list akare nibo
      List<TaskModel> list = [];
      for(Map<String,dynamic> jsonData in response.body!['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _progresstaskList = list;
      print(_progresstaskList);
    }else{
      if(mounted){
        showSnackBarMessage(context, response.errorMessage!);

      }
    }
    print('ok');
    _getProgressTaskInProgress = false;
    if(mounted){
      setState(() {

      });
    }


  }
}
