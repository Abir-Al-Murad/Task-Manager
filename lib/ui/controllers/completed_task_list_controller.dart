import 'package:get/get.dart';
import 'package:taskmanager/data/models/task_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';

class CompletedTaskListController extends GetxController{
  bool _inProgress = false;
  String? _errorMessage;
  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  List<TaskModel> _completedTaskList = [];
  List<TaskModel> get completedTaskList => _completedTaskList;


  Future<bool> getCompletedTaskList()async{
    bool isSuccess = false;

    NetworkResponse response = await NetworkCaller.getRequest(url: Urls.getCompletedTaskUrl);
    if(response.isSuccess){
      print('success');
      //Model e list akare nibo
      List<TaskModel> list = [];
      for(Map<String,dynamic> jsonData in response.body!['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _completedTaskList= list;
      _errorMessage = null;
      isSuccess = true;
    }else{
      _errorMessage = response.errorMessage;
    }
    _inProgress == false;
    update();
    return isSuccess;


  }


}