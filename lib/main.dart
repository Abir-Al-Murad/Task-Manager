import 'package:flutter/material.dart';
import 'package:taskmanager/app.dart';

import 'ui/controllers/auth_controller.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await AuthController.getUserData();
  runApp(Task_Manager());
}