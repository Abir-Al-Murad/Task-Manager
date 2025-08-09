import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taskmanager/ui/controllers/pin_verification_controller.dart';
import 'package:taskmanager/ui/screens/SignInScreen.dart';
import 'package:taskmanager/ui/screens/change_password.dart';
import 'package:taskmanager/widgets/centered_circular_progress_indicator.dart';
import 'package:taskmanager/widgets/screen_background.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';

class Pin_Verification_Screen extends StatefulWidget {
  Pin_Verification_Screen({super.key,required this.email});
  String email;

  static const String name  = '/Pin-Verification';


  @override
  State<Pin_Verification_Screen> createState() => _Pin_Verification_ScreenState();
}

class _Pin_Verification_ScreenState extends State<Pin_Verification_Screen> {
  final TextEditingController _otpTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final PinVerificationController _controller = Get.find<PinVerificationController>();

  @override
  void dispose() {
    _otpTEController.dispose();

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
                    "Pin Verification",
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "A 6 digits OTP has been sent to your email address",
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  PinCodeTextField(
                    length: 6,
                    obscureText: false,
                    keyboardType: TextInputType.number,
                    animationType: AnimationType.fade,
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(5),
                      fieldHeight: 50,
                      fieldWidth: 40,
                      activeFillColor: Colors.white,
                      selectedColor: Colors.green,
                      inactiveColor: Colors.grey,
                    ),
                    animationDuration: Duration(milliseconds: 300),
                    backgroundColor: Colors.white,
                    controller: _otpTEController,
                    appContext: context, //context mane this screen
                  ),
                  const SizedBox(height: 16),

                  GetBuilder<PinVerificationController>(
                    builder: (contler) {
                      return Visibility(
                        visible: contler.inProgress == false,
                        replacement: CenteredCircularProgressIndicator(),
                        child: ElevatedButton(
                          onPressed: _onTapSubmitButton,
                          child: Text("Verify"),
                        ),
                      );
                    }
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
    Get.offAllNamed(Signinscreen.name);
  }

  void _onTapSubmitButton() {
    _vefiryOTP();
  }

  Future<void> _vefiryOTP() async {

    final bool result = await _controller.vefiryOTP(widget.email.trim(), _otpTEController.text);
    if(result){
      _otpTEController.clear();
      showSnackBarMessage(context, _controller.responseMessage!);
      Get.toNamed(Change_Password_screen.name);
    }else{
      _otpTEController.clear();
      showSnackBarMessage(context, _controller.errorMessage!);
    }

    // NetworkResponse response = await NetworkCaller.getRequest(
    //   url: Urls.verifyOTPUrl(widget.email, _otpTEController.text),
    // );
    //
    // if (!mounted) return;
    //
    // _verfyingOTP = false;
    // setState(() {});
    //
    // if (response.isSuccess) {
    //   ResetModel.otp = _otpTEController.text;
    //   _otpTEController.clear(); // safe because mounted checked
    //   showSnackBarMessage(context, response.body!['data']);
    //   Navigator.pushNamed(context, Change_Password_screen.name);
    // } else {
    //   _otpTEController.clear(); // safe because mounted checked
    //   showSnackBarMessage(context, response.errorMessage!);
    // }
  }


}