import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:swagatham/sdtorage_manager.dart';
import 'package:swagatham/shared/logger.dart';


class CommonInterceptorConv extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final Map<String, dynamic> headers = options.headers;
    headers['Content-Type'] = 'application/json';
    // headers['Authorization'] = 'Token 5c69909f04a8755:97879dbac708e6b';
                  // 1);


            headers['authorization'] = "Token 51450fd5a37c10c:b4fa3ae9b5035ce"
     ;
  

    
print(_curlString(options));


    // headers['x-api-key'] = "5c8522e3b4674e8ea767c5dbabb127a6";
    debugRequest(options);
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // response.headers?.forEach((k, v) => print('$k: $v'));
    Console.log('🌍 🌍 🌍 Retrieved response from network');
    Console.log('⬅️ ⬅️ ⬅️ Response');
    Console.log(
        "status code:${response.statusCode}\n Response: ${response.data}");

    super.onResponse(response, handler);
  }

  debugRequest(
    RequestOptions options,
  ) {
    List<String> headers = [];
    List<String> queryParameters = [];
    List<String> data = [];
    String method = '';
    options.method != null ? method = options.method.toUpperCase() : 'METHOD';
    options.headers.forEach((k, v) => headers.add('$k: $v'));
    if (options.queryParameters != null) {
      options.queryParameters.forEach((k, v) => queryParameters.add('$k: $v'));
    }
    if (options.data != null) {
      data.add(options.data);
    }
    Console.info(
        "METHOD:${method} ${options.baseUrl}  \nheaders : ${headers.isEmpty ? 'null' : headers.map((e) => e).toString().substring(
              1,
              headers.map((e) => e).toString().length - 1,
            )} \nqueryParameters : ${queryParameters.isEmpty ? 'null' : queryParameters.map((e) => e).toString().substring(
              1,
              queryParameters.map((e) => e).toString().length - 1,
            )}\ndata : ${data.isEmpty ? 'null' : data.map((e) => e).toString().substring(1, data.map((e) => e).toString().length - 1)}");
  }
   String _curlString(RequestOptions request) {
    String result = '';
    result += "curl --request  ${request.method} '${request.uri}' \\\n";
    request.headers.forEach((k, v) => result += "--header '$k: $v' \\\n");
    final contentType =
        request.headers[HttpHeaders.contentTypeHeader]?.toLowerCase();
    if (contentType == null) {
      result = result.substring(0, result.length - 2);
      return result;
    }
    final body = request.data;
    result += "--data-raw '${body}'";
    return result;
  }
}
