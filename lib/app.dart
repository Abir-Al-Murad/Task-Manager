import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanager/controller_binder.dart';
import 'package:taskmanager/ui/screens/SignInScreen.dart';
import 'package:taskmanager/ui/screens/SignUpScreen.dart';
import 'package:taskmanager/ui/screens/add_new_task_screen.dart';
import 'package:taskmanager/ui/screens/change_password.dart';
import 'package:taskmanager/ui/screens/forgot_password_email.dart';
import 'package:taskmanager/ui/screens/main_nav_bar_holder_screen.dart';
import 'package:taskmanager/ui/screens/new_task_list_screen.dart';
import 'package:taskmanager/ui/screens/splash_screen.dart';
import 'package:taskmanager/ui/screens/update_profile_screen.dart';

class Task_Manager extends StatelessWidget {
  const Task_Manager({super.key});

  static  GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: navigator,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        textTheme: TextTheme(
          titleLarge: TextStyle(fontSize: 24,fontWeight: FontWeight.w700),
        ),
        inputDecorationTheme: InputDecorationTheme(
        fillColor: Colors.white,
        filled: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 16,vertical: 12),
        hintStyle: TextStyle(color: Colors.grey
        ),
        border: OutlineInputBorder(
            borderSide: BorderSide.none
        ),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none
        ),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide.none
        ),
        errorBorder: OutlineInputBorder(
            borderSide: BorderSide.none
        ),
      ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            fixedSize: Size.fromWidth(double.maxFinite),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8)
              ,),
            padding: EdgeInsets.symmetric(vertical: 12),
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),

        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.green,
          )
        )
      ),
      initialRoute: '/splash',
      initialBinding: ControllerBinder(),
      routes:{
        SplashScreen.name:(context)=> SplashScreen(),
        Signinscreen.name:(context)=> Signinscreen(),
        Signupscreen.name:(context)=> Signupscreen(),
        Forgot_Password_Email.name:(context)=> Forgot_Password_Email(),
        // Pin_Verification_Screen.name:(context)=> Pin_Verification_Screen(),
        Change_Password_screen.name:(context)=> Change_Password_screen(),
        MainNavBarHolderScreen.name:(context)=> MainNavBarHolderScreen(),
        AddNewTaskScreen.name:(context)=> AddNewTaskScreen(),
        UpdateProfileScreen.name:(context)=> UpdateProfileScreen(),
        NewTaskListScreen.name:(context)=> NewTaskListScreen(),
      },
    );
  }
}
