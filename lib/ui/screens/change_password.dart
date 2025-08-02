import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/data/models/reset_data_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';
import 'package:taskmanager/ui/screens/SignInScreen.dart';
import 'package:taskmanager/widgets/centered_circular_progress_indicator.dart';
import 'package:taskmanager/widgets/screen_background.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';

class Change_Password_screen extends StatefulWidget {
  const Change_Password_screen({super.key});

  static const String name  = '/change-password';


  @override
  State<Change_Password_screen> createState() => _Change_Password_screenState();
}

class _Change_Password_screenState extends State<Change_Password_screen> {
  final TextEditingController _confirmPasswordTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _resetInProgress = false;
  @override
  void dispose() {
    _passwordTEController.dispose();
    _confirmPasswordTEController.dispose();

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(26),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 80),
                  Text(
                    "Set Password",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Password should be more than 6 letters",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _passwordTEController,
                    decoration: InputDecoration(
                      hintText: "Password",
                    ),
                    validator: (String? value){
                      if((value?.length ?? 0) <=6){
                        return 'Enter a valid password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _confirmPasswordTEController,
                    decoration: InputDecoration(
                      hintText: "Confirm Password"
                    ),
                    validator: (String? value){
                      if((value ?? "" )!= _passwordTEController.text){
                        return "Confirm password doesn't match";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  Visibility(
                    visible: _resetInProgress == false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: _onTapSubmitButton,
                      child:Text("Confirm"),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Have an account?  ",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          letterSpacing: 0.4,
                        ),
                        children: [
                          TextSpan(
                            text: "Sign in",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w700,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = _onTapSignInButton,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSignInButton() {
    Navigator.pushNamedAndRemoveUntil(context, Signinscreen.name, (predicate)=>false);
  }
  void _onTapSubmitButton() {
    if(_formKey.currentState!.validate()){
      resetPassword();
    }
  }



  Future<void> resetPassword()async{
    _resetInProgress = true;
    setState(() {

    });
    Map<String,String> requestBody={
      "email":ResetModel.email,
      "OTP": ResetModel.otp,
      "password":_passwordTEController.text
    };

    NetworkResponse response = await NetworkCaller.postRequest(url: Urls.RecoverResetPasswordUrl,body: requestBody);

    if(!mounted) return;
    _resetInProgress = false;
    setState(() {

    });
    if(response.isSuccess){
      showSnackBarMessage(context, "Password Changed Successfully");
      Navigator.pushNamedAndRemoveUntil(context, Signinscreen.name, (predicate)=>false);

    }else{
      showSnackBarMessage(context, response.errorMessage!);
    }
  }
}
