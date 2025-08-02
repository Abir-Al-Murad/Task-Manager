import 'package:flutter/material.dart';
import 'package:taskmanager/data/models/task_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';
import 'package:taskmanager/widgets/centered_circular_progress_indicator.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';

enum TaskType { tNew, progress, completed,  cancelled }

class TaskCard extends StatefulWidget {
  const TaskCard({super.key, required this.taskType, required this.taskModel, required this.onStatusUpadate});
  final TaskType taskType;
  final TaskModel taskModel;
  final VoidCallback onStatusUpadate;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool _updateTaskStatusInProgress = false;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.taskModel.title, style: Theme.of(context).textTheme.titleLarge),
            Text(widget.taskModel.description, style: TextStyle(color: Colors.black54)),
            Text("Date: ${widget.taskModel.createdDate}"),
            const SizedBox(height: 8),
            Row(
              children: [
                Chip(
                  label: Text(widget.taskModel.status, style: TextStyle(color: Colors.white)),
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  backgroundColor: _getTaskChipColor(),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide.none
                  ),
                ),
                Spacer(),
                IconButton(onPressed: () {
                  // _updateTaskStatus();
                }, icon: Icon(Icons.delete)),
                Visibility(
                  visible: _updateTaskStatusInProgress ==false,
                  replacement: CenteredCircularProgressIndicator(),
                  child: IconButton(onPressed: () {
                    _showEditTaskStatusDialog();
                  }, icon: Icon(Icons.edit)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getTaskChipColor(){
    switch(widget.taskType){
      case TaskType.tNew:
        return Colors.blue;
      case TaskType.progress:
        return Colors.purple;
      case TaskType.completed:
        return Colors.blue;
      case TaskType.cancelled:
        return Colors.red;
    }

  }

  String _getTaskTypeName(){
    switch(widget.taskType){

      case TaskType.tNew:
        return 'New';
      case TaskType.progress:
        return "Progress";
      case TaskType.completed:
        return "Completed";
      case TaskType.cancelled:
        return "Cancelled";
    }
  }

  void _showEditTaskStatusDialog(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text("Change Status"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text("New"),
              trailing: _getTaskStatusTrailing(TaskType.tNew),
              onTap: (){
                if(widget.taskType == TaskType.tNew){
                  return;
                }else{
                  _updateTaskStatus("New");
                }
              },
            ),ListTile(
              title: Text("In Progress"),
              trailing: _getTaskStatusTrailing(TaskType.progress),
              onTap: (){
                if(widget.taskType == TaskType.progress){
                  return;
                }else{
                  _updateTaskStatus("Progress");
                }
              },

            ),ListTile(
              title: Text("Completed"),
              trailing: _getTaskStatusTrailing(TaskType.completed),
              onTap: (){
                if(widget.taskType == TaskType.completed){
                  return;
                }else{
                  _updateTaskStatus("Completed");
                }
              },

            ),ListTile(
              title: Text("Cancelled"),
              trailing: _getTaskStatusTrailing(TaskType.cancelled),
              onTap: (){
                if(widget.taskType == TaskType.cancelled){
                  return;
                }else{
                  _updateTaskStatus("Cancelled");
                }
              },

            ),
          ],
        ),
      );
    });
  }
  Widget? _getTaskStatusTrailing(TaskType type){
    return widget.taskType == type?Icon(Icons.check):null;
  }
  
  Future<void> _updateTaskStatus(String s)async{
    Navigator.pop(context);
    _updateTaskStatusInProgress = true;
    if(mounted){
      setState(() {
      });
    }
    NetworkResponse response =await NetworkCaller.getRequest(url: Urls.UpdateTaskStatusCountListUrl(widget.taskModel.id, s));
    _updateTaskStatusInProgress = false;
    if(mounted){
      setState(() {

      });
    }
    if(response.isSuccess){
      widget.onStatusUpadate();
    }else{
      if(mounted){
        showSnackBarMessage(context, response.errorMessage!);
      }
    }
  }
}
