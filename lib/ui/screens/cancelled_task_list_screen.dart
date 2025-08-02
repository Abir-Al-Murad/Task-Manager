import 'package:flutter/material.dart';
import 'package:taskmanager/data/models/task_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';
import 'package:taskmanager/widgets/Task_Card.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';

class CancelledTaskListScreen extends StatefulWidget {
  const CancelledTaskListScreen({super.key});

  @override
  State<CancelledTaskListScreen> createState() => _CancelledTaskListScreenState();
}

class _CancelledTaskListScreenState extends State<CancelledTaskListScreen> {
  bool _getCancelledTaskInProgress = false;
  List<TaskModel> _cancelledtaskList = [];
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
          itemCount: _cancelledtaskList.length,
          itemBuilder: (context, index) {
            return TaskCard(taskType: TaskType.cancelled,taskModel: _cancelledtaskList[index], onStatusUpadate: () {
              _getCompletedTaskList();
            },);
          }
      ),
    );

  }
  Future<void> _getCompletedTaskList()async{
    setState(() {
      _getCancelledTaskInProgress = true;
    });
    NetworkResponse response = await NetworkCaller.getRequest(url: Urls.getCancelledTaskUrl);
    if(response.isSuccess){
      print('success');
      //Model e list akare nibo
      List<TaskModel> list = [];
      for(Map<String,dynamic> jsonData in response.body!['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _cancelledtaskList = list;
      print(_cancelledtaskList);
    }else{
      if(mounted){
        showSnackBarMessage(context, response.errorMessage!);
      }
    }
    print('ok');
    _getCancelledTaskInProgress = false;
    if(mounted){
      setState(() {

      });
    }


  }

}
