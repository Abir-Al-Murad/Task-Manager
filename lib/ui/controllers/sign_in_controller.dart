import 'package:get/get.dart';
import 'package:taskmanager/data/models/user_model.dart';
import 'package:taskmanager/data/urls.dart';
import 'package:taskmanager/ui/controllers/auth_controller.dart';

import '../../data/services/network_caller.dart';

class SignInController extends GetxController{

  bool _inProgress = false;
  String? _errorMessage;

  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;

  Future<bool> signIn(String email,String password) async {
    bool isSuccess = false;
    _inProgress = true;
    update();
    Map<String,String> requestBody = {
      'email':email,
      'password': password,
    };
    NetworkResponse response = await NetworkCaller.postRequest(
        url: Urls.loginUrl,
        body: requestBody,
        isFromLogin: true
    );
    if(response.isSuccess){
      User_Model usermodel = User_Model.fromJson(response.body!['data']);
      String token = response.body!['token'];
      await AuthController.saveUserData(usermodel, token);
      isSuccess = true;
      _errorMessage = null;
    }else{
      _errorMessage = response.errorMessage;
    }
    _inProgress = false;
    update();
    return isSuccess;
  }

}