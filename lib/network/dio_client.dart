import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' show GetxService;
import '../secrets/api_secrets.dart';
import '../services/local_storage_service.dart';
import 'logging_interceptor.dart';

class DioClient extends GetxService {
  late ServerType serverType;
  late final Dio _dio;

  DioClient(this.serverType) {
    debugPrint("Running server: ${serverType.name}");
    _dio = Dio(BaseOptions(baseUrl: ApiSecrets.getBaseUrl))
      ..interceptors.add(Logging());
  }

  void initialize() {
    final token = LocalStorageService.token;
    if (token != null) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    }
  }

  Dio get dio => _dio;
  //==========================================

  static const String errorMsgNoInternet =
      "Something went wrong. Please check your internet connection or try again later.";

  static const String errorMsgSomethingWrong =
      "Something went wrong. Please try again later";

  //==========================================

  static Map<String, dynamic> errorResponse(String message) {
    return CommonResponse(status: 0, message: message).toJson();
  }

  static Map<String, dynamic> dioErrorHandler(DioException e) {
    debugPrint('dioErrorHandler: ${e.type} ${e.message}');
    if (e.type == DioExceptionType.cancel) {
      return errorResponse("");
    }
    if (e.type == DioExceptionType.connectionError) {
      return errorResponse(errorMsgNoInternet);
    }

    // The request was made and the server responded with a status code
    // that falls out of the range of 2xx and is also not 304.
    if (e.response != null) {
      debugPrint('Dio error!');
      debugPrint('STATUS: ${e.response?.statusCode}');
      debugPrint('DATA: ${e.response?.data}');
      debugPrint('HEADERS: ${e.response?.headers}');

      if (e.response!.statusCode == HttpStatus.unauthorized ||
          e.response!.statusCode == HttpStatus.forbidden) {
        //For dialogue
        AppDialog.showUnauthorizedAlert();
        return errorResponse('');
      }

      if (e.response!.data is Map &&
          (e.response!.data as Map).containsKey('message')) {
        return e.response!.data;
        // return errorResponse(e.response!.data['message'].toString());
      }
    } else {
      // Error due to setting up or sending the request
      debugPrint('Error sending request!');
      debugPrint(e.message);
      if (e.message != null && e.message!.isNotEmpty) {
        return errorResponse(e.message!);
      }
    }

    debugPrint('Dio ERROR  ${e.error}\n');

    if (e.error != null) {
      return errorResponse(e.error.toString());
    }
    return errorResponse(errorMsgSomethingWrong);
  }

  static Map<String, dynamic> exceptionHandler(e) {
    debugPrint("Web Error: $e");
    debugPrint("e Type: ${e.runtimeType.toString()}");
    if (e is SocketException) {
      return errorResponse(errorMsgNoInternet);
    } else if (e is TimeoutException) {
      return errorResponse(errorMsgNoInternet);
    } else if (e is FormatException) {
      return errorResponse(e.toString());
      // return errorResponse(errorMsgSomethingWrong);
    } else {
      return errorResponse(e.toString());
      // return errorResponse(errorMsgSomethingWrong);
    }
  }

  Future<T> _fetchMockDataCall<T>({
    Map? mockData,
    required T Function(dynamic json) decoder,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    return decoder(mockData ?? CommonResponse.mock);
  }

  //============== [ Safe Api Call ] ==============
  Future<T> safeApiCall<T>({
    required ApiMethod method,
    required String endpoint,
    required T Function(dynamic json) decoder,
    Map<String, String>? headers,
    Map? body,
    Map<String, String>? param,
    Map<String, dynamic>? mockData,
    CancelToken? cancelToken,
  }) async {
    try {
      if (serverType == ServerType.mock) {
        return _fetchMockDataCall(decoder: decoder, mockData: mockData);
      }

      final hasInternet = await FrequentFunctions.hasInternetConnection;
      debugPrint("hasInternet: $hasInternet");

      if (!hasInternet) {
        return decoder(errorResponse(errorMsgNoInternet));
      }

      if (headers != null) {
        _dio.options.headers.addAll(headers);
      }

      Response response;
      switch (method) {
        case ApiMethod.get:
          response = await _dio.get(endpoint,
              queryParameters: param, cancelToken: cancelToken);
          break;
        case ApiMethod.post:
          response = await _dio.post(endpoint,
              data: (body == null) ? null : json.encode(body),
              queryParameters: param,
              cancelToken: cancelToken);
          break;
        case ApiMethod.put:
          response = await _dio.put(
            endpoint,
            data: (body == null) ? null : json.encode(body),
            queryParameters: param,
            cancelToken: cancelToken,
          );
          break;
        case ApiMethod.patch:
          response = await _dio.patch(
            endpoint,
            data: (body == null) ? null : json.encode(body),
            queryParameters: param,
            cancelToken: cancelToken,
          );
          break;
        case ApiMethod.delete:
          response = await _dio.delete(
            endpoint,
            data: (body == null) ? null : json.encode(body),
            queryParameters: param,
            cancelToken: cancelToken,
          );
          break;
      }

      return decoder(_responseHandler(response));
    } on DioException catch (e) {
      return decoder(dioErrorHandler(e));
    } catch (e) {
      debugPrint("Web Error: $e");
      return decoder(exceptionHandler(e));
    }
  }

  Future<dynamic> safeFormDataRequest({
    required ApiMethod method,
    required String endpoint,
    Map<String, String>? headers,
    required FormData body,
    required Function(dynamic json) decoder,
    ProgressCallback? onSendProgress,
    Map<String, dynamic>? mockData,
  }) async {
    if (serverType == ServerType.mock) {
      return _fetchMockDataCall(decoder: decoder, mockData: mockData);
    }

    try {
      final hasInternet = await FrequentFunctions.hasInternetConnection;
      debugPrint("hasInternet: $hasInternet");

      if (!hasInternet) {
        return decoder(errorResponse(errorMsgNoInternet));
      }

      final options = Options();
      if (headers != null) {
        options.headers?.addAll(headers);
      }

      Response response;
      if (method == ApiMethod.post) {
        response = await _dio.post(
          endpoint,
          data: body,
          options: options,
          onSendProgress: onSendProgress,
        );
      } else if (method == ApiMethod.put) {
        response = await _dio.put(
          endpoint,
          data: body,
          options: options,
          onSendProgress: onSendProgress,
        );
      } else {
        throw Exception(
            "ApiMethod ${method.toString()} cannot be used in form-data requests.");
      }

      return decoder(_responseHandler(response));
    } on DioException catch (e) {
      return decoder(dioErrorHandler(e));
    } catch (e) {
      debugPrint("Web Error: $e");
      return decoder(exceptionHandler(e));
    }
  }

  dynamic _responseHandler(Response response) {
    //Note: Special case handle. Where status = 1 means true and 0 means false
    final map = json.decode(response.toString());
    // map['success'] = (map['status'] == 1);

    return map;
  }
}
