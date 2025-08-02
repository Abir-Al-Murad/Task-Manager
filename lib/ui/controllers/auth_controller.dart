import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmanager/data/models/user_model.dart';

class AuthController{
  static User_Model? user_model;
  static String? accessToken;

  static const String _userDataKey = 'user-data';
  static const String _tokenKey = 'token';

  static Future<void> saveUserData(User_Model model,String token)async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_userDataKey, jsonEncode(model.toJson()));
    await sharedPreferences.setString(_tokenKey, token);
    user_model = model;
    accessToken = token;
  }
  static Future<void> updateUserData(User_Model model)async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_userDataKey, jsonEncode(model.toJson()));
    user_model = model;
  }
  static Future<void> getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    final userJson = sharedPreferences.getString('user-data');
    final token = sharedPreferences.getString('token');

    if (userJson != null && token != null) {
      user_model = User_Model.fromJson(jsonDecode(userJson));
      accessToken = token;
    } else {
      user_model = null;
      accessToken = null;
    }
  }


  static Future<void> clearData()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
    accessToken = null;
    user_model = null;
  }

  static Future<bool> isUserLoggedIn()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString('token');
    if(token !=null){
      await getUserData();
      return true;
    }else{
      return false;
    }

  }

}