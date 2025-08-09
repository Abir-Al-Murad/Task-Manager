import 'package:get/get.dart';
import 'package:taskmanager/data/models/reset_data_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';

class PinVerificationController extends GetxController{
  bool _inProgress = false;
  String? _errorMessage;
  String? _responseMessage;


  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  String? get responseMessage => _responseMessage;
  Future<bool> vefiryOTP(String email,String otp) async {
    bool _isSuccess = false;
    _inProgress = true;
    update();

    NetworkResponse response = await NetworkCaller.getRequest(
      url: Urls.verifyOTPUrl(email, otp),
    );

    _inProgress = false;
    update();

    if (response.isSuccess) {
      _isSuccess = true;
      ResetModel.otp = otp;
      _errorMessage = null;
      _responseMessage = response.body!['data'];
    } else {
      _errorMessage = response.errorMessage;
    }
    return _isSuccess;

  }

}