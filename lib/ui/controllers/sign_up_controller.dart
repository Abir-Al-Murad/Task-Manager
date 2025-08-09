import 'package:get/get.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';

class SignUpController extends GetxController{

  bool _inProgress = false;
  String? _errorMessage;

  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;

  Future<bool> signup(String email,String password, String firstname,String lastname,String mobile)async {
    bool IsSuccess = false;
    _inProgress = true;
    update();
    Map<String, String> requestBody = {
      "email": email,
      "firstName": firstname,
      "lastName": lastname,
      "mobile": mobile,
      "password": password
    };
    NetworkResponse response = await NetworkCaller.postRequest(url: Urls.registrationUrl,body: requestBody);
    if(response.isSuccess){
        IsSuccess = true;
      _errorMessage = null;
    }else{
      _errorMessage = response.errorMessage;
    }

    _inProgress = false;
    update();
    return IsSuccess;
  }
}