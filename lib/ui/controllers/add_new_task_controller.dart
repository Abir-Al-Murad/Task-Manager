import 'package:get/get.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';

class AddNewTaskController extends GetxController{
  bool _inProgress = false;
  String? _errorMessage;
  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;

  Future<bool> addNewTask(String title, String description)async{
    bool isSuccess = false;

    Map<String,String> requestBody = {
      "title":title,
      "description": description,
      "status":"New"

    };
    _inProgress = true;
    update();
    NetworkResponse response = await NetworkCaller.postRequest(url: Urls.createNewTask,body: requestBody);
    if(response.isSuccess){
      _errorMessage = null;
      isSuccess = true;
    }else{
      _errorMessage = response.errorMessage;
    }
    _inProgress = false;
    update();
    return isSuccess;

  }

}