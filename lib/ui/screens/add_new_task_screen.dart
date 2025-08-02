import 'package:flutter/material.dart';
import 'package:taskmanager/data/services/network_caller.dart';
import 'package:taskmanager/data/urls.dart';
import 'package:taskmanager/ui/screens/main_nav_bar_holder_screen.dart';
import 'package:taskmanager/widgets/TMAppBar.dart';
import 'package:taskmanager/widgets/centered_circular_progress_indicator.dart';
import 'package:taskmanager/widgets/screen_background.dart';
import 'package:taskmanager/widgets/snack_bar_message.dart';

class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});

  static const String name = '/add-new-task';

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _descriptionTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _addNewTaskInProgress = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(),
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                const SizedBox(
                  height: 40,
                ),
                Text("Add New Task",style: Theme.of(context).textTheme.titleLarge,),
                const SizedBox(height: 16,),
                TextFormField(
                  controller: _titleTEController,
                  decoration: InputDecoration(
                    hintText: 'Title'
                  ),
                  validator: (String? value){
                    if(value?.trim().isEmpty??true){
                      return "Enter your title";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8,),

                TextFormField(
                  controller: _descriptionTEController,
                  maxLines: 5,
                  decoration: InputDecoration(
                      hintText: 'Description'
                  ),
                  validator: (String? value){
                    if(value?.trim().isEmpty??true){
                      return "Enter your title";
                    }
                    return null;
                  },


                ),
                const SizedBox(height: 16,),
                Visibility(
                    visible: _addNewTaskInProgress == false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(onPressed: _onTapSubmitButton, child: Icon(Icons.arrow_circle_right_outlined)))

              ],
            ),
          ),
        ),
      ),
    );
  }
  void _onTapSubmitButton()async{
    if(_formKey.currentState!.validate()){
      await _addNewTask();
    }
  }
  Future<void> _addNewTask()async{
    _addNewTaskInProgress = true;
    setState(() {});
    Map<String,String> requestBody = {
        "title":_titleTEController.text.trim(),
        "description": _descriptionTEController.text.trim(),
        "status":"New"

    };
    _addNewTaskInProgress = false;
    setState(() {

    });
    NetworkResponse response = await NetworkCaller.postRequest(url: Urls.createNewTask,body: requestBody);
    if(response.isSuccess){
      _titleTEController.clear();
      _descriptionTEController.clear();
      showSnackBarMessage(context, "Added New Task");
      Navigator.pushNamedAndRemoveUntil(context, MainNavBarHolderScreen.name,(predicate)=>false);
    }else{
      showSnackBarMessage(context, response.errorMessage!);
    }

  }
  @override
  void dispose() {
    _descriptionTEController.dispose();
    _titleTEController.dispose();
    super.dispose();
  }
}
