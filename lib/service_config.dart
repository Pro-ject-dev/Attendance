import 'dart:convert';
import 'dart:io' as HTTP;
import 'package:dio/dio.dart';
import 'package:swagatham/util/commen_intercepter.dart';
import 'package:swagatham/util/network_exception.dart';


const String Serverurl = 'https://mycampus.amrita.edu/api/method/';
const String authServiceUrl = '$Serverurl';
const _defaultConnectTimeout = Duration(milliseconds: 60000);
const _defaultReceiveTimeout = Duration(milliseconds: 60000);
CancelToken globalCancelToken = CancelToken();

HttpClient? http;

class HttpClient {
  static Map<String, String> requestHeaders = {
    "Content-Type": "x-www-form-urlencoded",
    "Authorization": "bearer guest",
  };

  String accessToken = 'guest';
  final Dio authService;

  HttpClient({
    required this.authService,
  });
  

  factory HttpClient.init({Map<String, String>? headers}) {
    http = HttpClient(
      authService: Dio(BaseOptions(
          baseUrl: authServiceUrl,
          connectTimeout: _defaultConnectTimeout,
          receiveTimeout: _defaultReceiveTimeout,
          receiveDataWhenStatusError: true,
          headers: headers ?? requestHeaders)),
    );
    http!.authService.interceptors.add(CommonInterceptor());

 return http!;
  }

  Future<dynamic> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      var response = await http!.authService.get(
        uri,
        queryParameters: queryParameters,
        options: options,
        cancelToken: globalCancelToken,
        onReceiveProgress: onReceiveProgress,
      );

      return response;
    } on HTTP.SocketException catch (e) {
      throw HTTP. SocketException(e.toString());
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      throw NetworkExceptions.getDioException(e);
    }
  }

  Future<dynamic> post(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      var response = await http!.authService.post(
        uri,
        data: json.encode(data),
        queryParameters: queryParameters,
        options: options,
        cancelToken: globalCancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      return response;
    } on HTTP. SocketException catch (e) {
      throw HTTP. SocketException(e.toString());
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      NetworkExceptions.getDioException(e);
    }
  }
  Future<dynamic> request(
  String uri, {
 
  Map<String, dynamic>? queryParameters,
  dynamic data,
  Options? options,
  CancelToken? cancelToken,
  ProgressCallback? onSendProgress,
  ProgressCallback? onReceiveProgress,
}) async {
  try {
    final response = await http!.authService.request(
      uri,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: globalCancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );


    return response;
  } on  HTTP.SocketException catch (e) {
    throw HTTP.SocketException(e.toString());
  } on FormatException {
    throw FormatException("Unable to process the data");
  } catch (e) {
    throw NetworkExceptions.getDioException(e);
  }
}

}
fromJson(Map<String, dynamic> data) {
  return json.decode(json.encode(data));
}
fromJSon(Map<String, dynamic> data) {
  return jsonDecode(jsonEncode(data));
}