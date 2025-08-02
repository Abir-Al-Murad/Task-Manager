import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/data/models/reset_data_model.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';
import 'package:taskmanager/ui/screens/pin_verification_screen.dart';
import 'package:taskmanager/widgets/centered_circular_progress_indicator.dart';
import 'package:taskmanager/widgets/screen_background.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';

class Forgot_Password_Email extends StatefulWidget {
  const Forgot_Password_Email({super.key});

  static const String name  = '/forgot-password-email';


  @override
  State<Forgot_Password_Email> createState() => _Forgot_Password_EmailState();
}

class _Forgot_Password_EmailState extends State<Forgot_Password_Email> {
  final TextEditingController _emailTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _forgotbuttonInProgress = false;
  @override
  void dispose() {
    _emailTEController.dispose();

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
                    "Your Email Address",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "A 6 digits OTP will be sent to your email address",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _emailTEController,
                    textInputAction: TextInputAction.next,
                    // autovalidateMode: AutovalidateMode.always,
                    decoration: InputDecoration(hintText: "Email"),
                    validator: (String? value){
                      String email = value??"";
                      if(EmailValidator.validate(email)==false){
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  Visibility(
                    visible: _forgotbuttonInProgress == false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: _onTapSubmitButton,
                      child: Icon(Icons.arrow_circle_right_outlined),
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
    Navigator.pop(context);
  }
  void _onTapSubmitButton(){
    if(_formKey.currentState!.validate()){
      _onTapForgotPasswordButton();
    }
  }



  void _onTapForgotPasswordButton() async{
    _forgotbuttonInProgress = true;
    setState(() {

    });
    NetworkResponse response = await NetworkCaller.getRequest(url: Urls.forgotPasswordUrl(_emailTEController.text.trim()));
    if(mounted){
      _forgotbuttonInProgress = false;
      setState(() {

      });
    }
    if (!mounted) return;

    if (response.isSuccess) {
      showSnackBarMessage(context, response.body!['data']);
      ResetModel.email = _emailTEController.text;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Pin_Verification_Screen(email: _emailTEController.text),
        ),
      );
    } else {
      showSnackBarMessage(context, response.errorMessage!);
    }


  }
}
