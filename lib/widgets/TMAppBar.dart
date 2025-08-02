import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:taskmanager/ui/controllers/auth_controller.dart';
import 'package:taskmanager/ui/screens/SignInScreen.dart';
import 'package:taskmanager/ui/screens/update_profile_screen.dart';

class TMAppBar extends StatefulWidget implements PreferredSizeWidget{
  const TMAppBar({
    super.key,
  });

  @override
  State<TMAppBar> createState() => _TMAppBarState();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

}

class _TMAppBarState extends State<TMAppBar> {

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTapProfileBar,
      child: AppBar(
        backgroundColor: Colors.green,
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AuthController.user_model?.photo == null ?null:MemoryImage(base64Decode(AuthController.user_model!.photo!)),
            ),

            const SizedBox(width: 16,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AuthController.user_model!.fullName,style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),),
                  Text(AuthController.user_model?.email ??' ',style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),),
                ],
              ),
            ),
            IconButton(onPressed: _onTapLogOutButton, icon: Icon(Icons.logout,)),
          ],
        ),
      ),
    );
  }

  void _onTapLogOutButton()async{
    await AuthController.clearData();
    Navigator.pushNamedAndRemoveUntil(context , Signinscreen.name,(predicate)=>false);
  }

  void _onTapProfileBar(){
    if(ModalRoute.of(context)!.settings.name != UpdateProfileScreen.name){
      Navigator.pushNamed(context, UpdateProfileScreen.name);

    }
  }
}

