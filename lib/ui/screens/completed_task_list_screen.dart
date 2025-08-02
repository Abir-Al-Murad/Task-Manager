import 'package:flutter/material.dart';
import 'package:taskmanager/data/models/task_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/widgets/Task_Card.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';

import '../../data/urls.dart';

class CompletedTaskListScreen extends StatefulWidget {
  const CompletedTaskListScreen({super.key});

  @override
  State<CompletedTaskListScreen> createState() => _CompletedTaskListScreenState();
}

class _CompletedTaskListScreenState extends State<CompletedTaskListScreen> {
  bool _getCompletedTaskInProgress = false;
  List<TaskModel> _completedtaskList = [];
  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((_){
      _getCompletedTaskList();

    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ListView.builder(
          itemCount: _completedtaskList.length,
          itemBuilder: (context, index) {
            return TaskCard(taskType: TaskType.completed,taskModel: _completedtaskList[index], onStatusUpadate: () {
              _getCompletedTaskList();
            },);
          }
      ),
    );

  }
  Future<void> _getCompletedTaskList()async{
    setState(() {
      _getCompletedTaskInProgress = true;
    });
    NetworkResponse response = await NetworkCaller.getRequest(url: Urls.getCompletedTaskUrl);
    if(response.isSuccess){
      print('success');
      //Model e list akare nibo
      List<TaskModel> list = [];
      for(Map<String,dynamic> jsonData in response.body!['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _completedtaskList = list;
      print(_completedtaskList);
    }else{
      if(mounted){
        showSnackBarMessage(context, response.errorMessage!);

      }
    }
    print('ok');
    _getCompletedTaskInProgress = false;
    if(mounted){
      setState(() {

      });
    }


  }

}
