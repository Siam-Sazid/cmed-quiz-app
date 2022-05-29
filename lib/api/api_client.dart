import 'dart:convert';

import 'package:dio/adapter.dart';
import 'package:dio/dio.dart';
import 'dart:io';

class ApiClient {
  late Dio _dio;
  var options = BaseOptions(
    baseUrl: 'https://www.xyz.com/api', ////Env.value.baseUrl
    connectTimeout: 30000,
    receiveTimeout: 30000,
  );

  ApiClient() {
    _dio = Dio(options);
    (_dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
        (HttpClient client) {
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
  }

  Dio getDio() {
    return _dio;
  }

  Future<Response?> getFutureResponse(String url) async {
    try {
      return await _dio.get(url);
    } catch (e) {
      return null;
    }
  }

  Future<Response?> getFutureResponseWithAuthorization(
      String url, String token) async {
    try {
      return await _dio.get(url,
          options: Options(headers: {
            HttpHeaders.contentTypeHeader: "application/json",
            HttpHeaders.authorizationHeader: 'Bearer $token',
          }));
    } catch (e) {
      return null;
    }
  }

  Future<Response?> postFutureRequestWithAuthorization(
      String url, String token, dynamic jsonData) async {
    try {
      return await _dio.post(
        url,
        options: Options(headers: {
          HttpHeaders.contentTypeHeader: "application/json",
          HttpHeaders.authorizationHeader: 'Bearer $token',
        }),
        data: jsonEncode(jsonData),
      );
    } catch (e) {
      return null;
    }
  }
}
