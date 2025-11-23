import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_getx/data/exceptions.dart';
import 'package:flutter_getx/data/network/base_api_services.dart';
import 'package:http/http.dart' as http;

class NetworkApiServices extends BaseApiServices {
  @override
  Future<dynamic> getApiResponse(String url) async {
    dynamic responseJson;
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException();
    } on HttpException {
      throw ServerException();
    } on FormatException {
      throw ServerException('Invalid Response format');
    } on TimeoutException {
      throw RequestTimeoutException();
    }
    return responseJson;
  }

  @override
  Future<dynamic> postApiResponse(var data, String url) async {
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
      'x-api-key': 'reqres-free-v1',
    };
    dynamic responseJson;
    try {
      final response = await http
          .post(Uri.parse(url), body: jsonEncode(data), headers: headers)
          .timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);
    } on SocketException {
      throw InternetException();
    } on HttpException {
      throw ServerException();
    } on FormatException {
      throw ServerException('Invalid Response format');
    } on TimeoutException {
      throw RequestTimeoutException();
    }
    return responseJson;
  }

  returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw ServerException('Bad Request: ${response.body}');
      case 401:
      case 403:
        throw ServerException('Unauthorized: ${response.body}');
      case 500:
      default:
        throw ServerException(
          'Error occurred with StatusCode : ${response.statusCode}',
        );
    }
  }
}
