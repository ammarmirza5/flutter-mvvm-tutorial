import 'package:flutter_getx/data/network/network_api_services.dart';
import 'package:flutter_getx/models/home/user_list_model.dart';
import 'package:flutter_getx/res/app_urls/app_url.dart';

class HomeRepository {
  final _apiService = NetworkApiServices();

  Future<UserListModel> usersListApi() async {
    dynamic response = await _apiService.getApiResponse(AppUrl.usersListApi);
    return UserListModel.fromJson(response);
  }
}
