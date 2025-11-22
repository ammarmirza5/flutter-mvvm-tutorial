abstract class BaseApiServices {
  Future<dynamic> getApiResponse(String url);
  Future<dynamic> postApiResponse(var data, String url);
}
