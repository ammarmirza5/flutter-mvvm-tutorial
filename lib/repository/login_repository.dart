import 'package:flutter_getx/data/network/network_api_services.dart';
import 'package:flutter_getx/res/app_urls/app_url.dart';

class LoginRepository {
  final _apiService = NetworkApiServices();

  Future<dynamic> loginApi(data) async {
    dynamic response = await _apiService.postApiResponse(
      data,
      AppUrl.loginEndPoint,
    );
    return response;
  }
}
