import 'package:flutter_getx/data/response/status.dart';
import 'package:flutter_getx/models/home/user_list_model.dart';
import 'package:flutter_getx/repository/home_repository.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final api = HomeRepository();

  final rxRequestStatus = Status.LOADING.obs;
  final userList = UserListModel().obs;

  void setRxRequestStatus(Status _value) => rxRequestStatus.value = _value;
  void setUserList(UserListModel _value) => userList.value = _value;
  void userListApi() {
    api
        .usersListApi()
        .then((value) {
          setRxRequestStatus(Status.SUCCESS);
          setUserList(value);
          print("User List Success");
        })
        .onError((error, stackTrace) {
          print("User List Error $error");
        });
  }
}
