import 'package:get/get.dart';
import 'package:taskmanager/data/models/task_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';

class NewTaskListController extends GetxController{
  bool _inProgress = false;
  String? _errorMessage;
  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  List<TaskModel> _newTaskList = [];
  List<TaskModel> get newTaskList => _newTaskList;

  Future<bool> getNewTaskList()async{
    bool isSuccess = false;
    print('Here');
    _inProgress = true;
    update();

    NetworkResponse response = await NetworkCaller.getRequest(url: Urls.getNewTaskUrl);
    if(response.isSuccess){
      print('success');
      //Model e list akare nibo
      List<TaskModel> list = [];
      for(Map<String,dynamic> jsonData in response.body!['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _newTaskList = list;
      print(_newTaskList);
      _errorMessage = null;
    }else{
      // if(mounted){  // jodi ei screen thake taholei ami ei context e eta ami show korabo
      //   showSnackBarMessage(context, response.errorMessage!);
      //
      // }
      _errorMessage = response.errorMessage;
    }
    print('ok');
    _inProgress = false;
    update();
    return isSuccess;


  }

}