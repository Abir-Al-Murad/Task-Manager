import 'package:get/get.dart';
import 'package:taskmanager/data/models/task_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';

class ProgressTaskListController extends GetxController {
  bool _inProgress = false;
  List<TaskModel> _progressTaskList = [];
  String? _errorMessage;

  bool get inProgress => _inProgress;
  List<TaskModel> get progressTaskList => _progressTaskList;
  String? get errorMessage => _errorMessage;

  Future<void> getProgressTaskList() async {
    _inProgress = true;
    update();

    NetworkResponse response = await NetworkCaller.getRequest(
      url: Urls.getProgressTaskUrl,
    );

    _inProgress = false;

    if (response.isSuccess) {
      _progressTaskList = (response.body!['data'] as List)
          .map((json) => TaskModel.fromJson(json))
          .toList();
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }

    update();
  }
}
