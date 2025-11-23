import 'package:flutter_getx/models/login/login_response_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserPreferenceModel {
  Future<bool> saveUser(LoginResponseModel loginResponseModel) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('token', loginResponseModel.token ?? '');
    return true;
  }

  Future<LoginResponseModel> getUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    return LoginResponseModel(token: token);
  }

  Future<bool> removeUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('token');
    return true;
  }
}
