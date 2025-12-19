import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../services/local_storage_service.dart';

class Logging extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    String? authToken = LocalStorageService.token;
    if (authToken != null && authToken.isNotEmpty) {
      options.headers.addAll({
        HttpHeaders.authorizationHeader: authToken,
      });
    }

    if (kDebugMode) {
      _CurlLogger.print(options);
    }

    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      log('RESPONSE(${response.statusCode}) => ${response.requestOptions.uri.toString()}'
          '\n'
          "api response: \n${jsonEncode(response.data)}");
    }

    if (response.data is Map) {
      response.data["statusCode"] = response.statusCode;
    }
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(
        'ERROR(${err.response?.statusCode}) => ${err.requestOptions.baseUrl + err.requestOptions.path}',
      );
    }

    if (err.response != null && err.response!.data is Map) {
      err.response!.data["status"] = 0;
      err.response!.data["statusCode"] = err.response!.statusCode;
    }
    return super.onError(err, handler);
  }
}

abstract class _CurlLogger {
  static print(RequestOptions options) {
    String curl = 'curl';
    curl += " --location '${options.uri}'";
    if (options.data != null) {
      // Add the data

      if (options.data is FormData) {
        for (MapEntry entry in (options.data as FormData).fields) {
          curl += " --form '${entry.key}=\"${entry.value}\"'";
        }

        for (MapEntry<String, MultipartFile> entry
        in (options.data as FormData).files) {
          curl += " --form '${entry.key}=@\"${entry.value.filename}\"'";
        }
      } else {
        curl += ' --data \'${options.data}\'';
      }
    }

    if (options.headers.isNotEmpty) {
      // Add the headers
      options.headers.forEach((key, value) {
        curl += ' --header \'$key: $value\'';
      });
    }
    log(curl);
  }
}
