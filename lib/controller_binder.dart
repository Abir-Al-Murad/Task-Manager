import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/add_new_task_controller.dart';
import 'package:taskmanager/ui/controllers/cancelled_task_list_controller.dart';
import 'package:taskmanager/ui/controllers/completed_task_list_controller.dart';
import 'package:taskmanager/ui/controllers/forget_password_controller.dart';
import 'package:taskmanager/ui/controllers/new_task_list_controller.dart';
import 'package:taskmanager/ui/controllers/pin_verification_controller.dart';
import 'package:taskmanager/ui/controllers/sign_in_controller.dart';
import 'package:taskmanager/ui/controllers/sign_up_controller.dart';

class ControllerBinder extends Bindings{
  @override
  void dependencies() {
    Get.put(SignInController());
    Get.put(NewTaskListController());
    Get.put(SignUpController());
    Get.put(AddNewTaskController());
    Get.put(CancelledTaskController());
    Get.put(CompletedTaskListController());
    Get.put(ForgotPasswordController());
    Get.put(PinVerificationController());
  }
}