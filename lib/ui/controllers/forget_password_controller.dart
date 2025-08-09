import 'package:get/get.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';

class ForgotPasswordController extends GetxController {
  bool _inProgress = false;
  String? _errorMessage;
  String? _responseMessage;


  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  String? get responseMessage => _responseMessage;

  Future<bool> sendResetEmail(String email) async {
    bool isSuccess = false;

    _inProgress = true;
    update();

    NetworkResponse response = await NetworkCaller.getRequest(
      url: Urls.forgotPasswordUrl(email.trim()),
    );

    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;
      _responseMessage = response.body?['data'];
    } else {
      _errorMessage = response.errorMessage;
      _responseMessage = null;
    }

    _inProgress = false;
    update();

    return isSuccess;
  }
}
