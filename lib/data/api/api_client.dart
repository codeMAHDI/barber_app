import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/request/request.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../utils/app_const/app_const.dart';
import '../local/shared_prefe.dart';
import 'api_url.dart';
import 'dart:async';
import 'package:mime/mime.dart';
import '../../core/app_routes/app_routes.dart';
import '../../utils/helper/ToastMsg/toast_message.dart';
import '../../utils/helper/token_manager.dart';

class ApiClient extends GetxService {
  static var client = http.Client();

  static const String somethingWentWrong = "Something Went Wrong";
  static const int timeoutInSeconds = 30;

  static bool _isRefreshing = false;
  static final List<Completer<void>> _requestQueue = [];

  static Future<http.Response> _invokeWithRetry(
      Future<http.Response> Function() requestFunc) async {
    if (_isRefreshing) {
      final completer = Completer<void>();
      _requestQueue.add(completer);
      await completer.future;
    }

    http.Response response = await requestFunc();

    if (response.statusCode == 401) {
      if (!_isRefreshing) {
        _isRefreshing = true;
        bool success = await _refreshToken();
        _isRefreshing = false;

        if (success) {
          for (var completer in _requestQueue) {
            completer.complete();
          }
          _requestQueue.clear();
          // Retry the original request
          response = await requestFunc();
        } else {
          _requestQueue.clear();
          _forceLogout();
        }
      } else {
        final completer = Completer<void>();
        _requestQueue.add(completer);
        await completer.future;

        response = await requestFunc();
      }
    }

    return response;
  }

  static Future<bool> _refreshToken() async {
    try {
      final email = await TokenManager.getEmail();
      final refreshToken = await TokenManager.getRefreshToken();

      if (email.isEmpty || refreshToken.isEmpty) return false;

      final response = await http.post(
        Uri.parse(ApiUrl.baseUrl + ApiUrl.refreshToken),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $refreshToken'
        },
        body: jsonEncode({"email": email, "refreshToken": refreshToken}),
      ).timeout(const Duration(seconds: timeoutInSeconds));

      if (response.statusCode == 200 || response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);
        String newAccessToken = jsonResponse['accessToken'] ?? "";
        String newRefreshToken = jsonResponse['refreshToken'] ?? refreshToken;

        if (newAccessToken.isNotEmpty) {
          String role = await TokenManager.getRole();
          await TokenManager.saveTokens(
            accessToken: newAccessToken,
            refreshToken: newRefreshToken,
            email: email,
            role: role,
          );
          return true;
        }
      }
      return false;
    } catch (e) {
      debugPrint("Error refreshing token: $e");
      return false;
    }
  }

  static void _forceLogout() async {
    await TokenManager.clearTokens();
    if (Get.currentRoute != AppRoutes.authScreen) {
      Get.offAllNamed(AppRoutes.authScreen);
      showCustomSnackBar("Session expired. Please login again.", isError: true);
    }
  }

  static Future<Response> getData(String uri, {Map<String, dynamic>? query, Map<String, String>? headers}) async {
    try {
      http.Response response = await _invokeWithRetry(() async {
        String token = await TokenManager.getAccessToken();
        var mainHeaders = {
          'Accept': 'application/json',
          'Authorization': token
        };

        debugPrint('====> API Call: $uri\nHeader: ${headers ?? mainHeaders}');

        return await client.get(
          Uri.parse(ApiUrl.baseUrl + uri),
          headers: headers ?? mainHeaders,
        ).timeout(const Duration(seconds: timeoutInSeconds));
      });

      return handleResponse(response, uri);
    } catch (e) {
      debugPrint('------------${e.toString()}');
      return const Response(statusCode: 1, statusText: somethingWentWrong);
    }
  }

  static Future<Response> postData(String uri, dynamic body, {Map<String, String>? headers, bool isContentType = true}) async {
    try {
      http.Response response = await _invokeWithRetry(() async {
        String token = await TokenManager.getAccessToken();
        var mainHeaders = isContentType
            ? {'Content-Type': 'application/json', 'Authorization': token}
            : {'Accept': 'application/json', 'Authorization': token};

        debugPrint('====> API Call: $uri\nHeader: ${headers ?? mainHeaders}');
        debugPrint('====> API Body: $body');

        return await client.post(
          Uri.parse(ApiUrl.baseUrl + uri),
          body: body,
          headers: headers ?? mainHeaders,
        ).timeout(const Duration(seconds: timeoutInSeconds));
      });

      return handleResponse(response, uri);
    } catch (e, s) {
      debugPrint('Error------------${e.toString()}');
      debugPrint('S------------${s.toString()}');
      return const Response(statusCode: 1, statusText: somethingWentWrong);
    }
  }

  static Future<Response> patchData(String uri, dynamic body, {Map<String, String>? headers, bool isContentType = true}) async {
    try {
      http.Response response = await _invokeWithRetry(() async {
        String token = await TokenManager.getAccessToken();
        var mainHeaders = isContentType
            ? {'Content-Type': 'application/json', 'Authorization': token}
            : {'Accept': 'application/json', 'Authorization': token};

        debugPrint('====> API Call: $uri\nHeader: ${headers ?? mainHeaders}');
        debugPrint('====> API Body: $body');

        return await client.patch(
          Uri.parse(ApiUrl.baseUrl + uri),
          body: body,
          headers: headers ?? mainHeaders,
        ).timeout(const Duration(seconds: timeoutInSeconds));
      });

      return handleResponse(response, uri);
    } catch (e) {
      debugPrint('------------${e.toString()}');
      return const Response(statusCode: 1, statusText: somethingWentWrong);
    }
  }

  static Future<Response> putData(String uri, dynamic body, {Map<String, String>? headers}) async {
    try {
      http.Response response = await _invokeWithRetry(() async {
        String token = await TokenManager.getAccessToken();
        var mainHeaders = {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token
        };

        debugPrint('====> API Call: $uri\nHeader: ${headers ?? mainHeaders}');
        debugPrint('====> API Body: $body');

        return await client.put(
          Uri.parse(ApiUrl.baseUrl + uri),
          body: jsonEncode(body),
          headers: headers ?? mainHeaders,
        ).timeout(const Duration(seconds: timeoutInSeconds));
      });

      return handleResponse(response, uri);
    } catch (e) {
      return const Response(statusCode: 1, statusText: somethingWentWrong);
    }
  }

  static Future<Response> postMultipartData(String uri, dynamic body, {List<MultipartBody>? multipartBody, Map<String, String>? headers}) async {
    try {
      http.Response response = await _invokeWithRetry(() async {
        String token = await TokenManager.getAccessToken();
        var mainHeaders = {
          'Accept': 'application/json',
          'Authorization': token,
        };

        debugPrint('====> API Call: $uri\nHeader: ${headers ?? mainHeaders}');
        debugPrint('====> API Body: $body with ${multipartBody?.length} picture');

        var request = http.MultipartRequest('POST', Uri.parse(ApiUrl.baseUrl + uri));
        request.fields.addAll(body);

        if (multipartBody != null && multipartBody.isNotEmpty) {
          for (var element in multipartBody) {
            debugPrint("path : ${element.file.path}");
            var mimeType = lookupMimeType(element.file.path);

            if (mimeType != null) {
              var multipartImg = await http.MultipartFile.fromPath(
                element.key,
                element.file.path,
                contentType: MediaType.parse(mimeType),
              );
              request.files.add(multipartImg);
            }
          }
        }

        request.headers.addAll(headers ?? mainHeaders);
        http.StreamedResponse streamedResponse = await request.send();
        final content = await streamedResponse.stream.bytesToString();

        return http.Response(
            content, streamedResponse.statusCode,
            headers: streamedResponse.headers,
            request: streamedResponse.request,
            reasonPhrase: streamedResponse.reasonPhrase);
      });

      return handleResponse(response, uri);
    } catch (e) {
      debugPrint('------------${e.toString()}');
      return const Response(statusCode: 1, statusText: somethingWentWrong);
    }
  }

  static Future<Response> patchMultipartData(String uri, dynamic body, {List<MultipartBody>? multipartBody, Map<String, String>? headers}) async {
    try {
      http.Response response = await _invokeWithRetry(() async {
        String token = await TokenManager.getAccessToken();
        var mainHeaders = {
          'Accept': 'application/json',
          "Content-Type": "multipart/form-data",
          'Authorization': token
        };

        debugPrint('====> API Call: $uri\nHeader: ${headers ?? mainHeaders}');
        debugPrint('====> API Body: $body with ${multipartBody?.length} picture');

        var request = http.MultipartRequest('PATCH', Uri.parse(ApiUrl.baseUrl + uri));
        request.fields.addAll(body);

        if (multipartBody != null && multipartBody.isNotEmpty) {
          for (var element in multipartBody) {
            debugPrint("path : ${element.file.path}");
            var mimeType = lookupMimeType(element.file.path);
            var multipartImg = await http.MultipartFile.fromPath(
              element.key,
              element.file.path,
              contentType: MediaType.parse(mimeType ?? 'image/jpeg'),
            );
            request.files.add(multipartImg);
          }
        }

        request.headers.addAll(headers ?? mainHeaders);
        http.StreamedResponse streamedResponse = await request.send();
        final content = await streamedResponse.stream.bytesToString();

        return http.Response(
            content, streamedResponse.statusCode,
            headers: streamedResponse.headers,
            request: streamedResponse.request,
            reasonPhrase: streamedResponse.reasonPhrase);
      });

      return handleResponse(response, uri);
    } catch (e) {
      debugPrint('------------${e.toString()}');
      return const Response(statusCode: 1, statusText: somethingWentWrong);
    }
  }

  static Future<Response> putMultipartData(String uri, Map<String, String> body, {List<MultipartBody>? multipartBody, List<MultipartListBody>? multipartListBody, Map<String, String>? headers}) async {
    try {
      http.Response response = await _invokeWithRetry(() async {
        String token = await TokenManager.getAccessToken();
        var mainHeaders = {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token.startsWith('Bearer') ? token : 'Bearer $token'
        };

        debugPrint('====> API Call: $uri\nHeader: ${headers ?? mainHeaders}');
        debugPrint('====> API Body: $body with ${multipartBody?.length} picture');

        var request = http.MultipartRequest('PUT', Uri.parse(ApiUrl.baseUrl + uri));
        request.fields.addAll(body);

        if (multipartBody != null && multipartBody.isNotEmpty) {
          for (var element in multipartBody) {
            debugPrint("path : ${element.file.path}");
            if (element.file.path.contains(".mp4")) {
              debugPrint("media type mp4 ==== ${element.file.path}");
              request.files.add(http.MultipartFile(
                element.key,
                element.file.readAsBytes().asStream(),
                element.file.lengthSync(),
                filename: 'video.mp4',
                contentType: MediaType('video', 'mp4'),
              ));
            } else if (element.file.path.contains(".png")) {
              debugPrint("media type png ==== ${element.file.path}");
              request.files.add(http.MultipartFile(
                element.key,
                element.file.readAsBytes().asStream(),
                element.file.lengthSync(),
                filename: 'image.png',
                contentType: MediaType('image', 'png'),
              ));
            } else {
               var mimeType = lookupMimeType(element.file.path);
               if(mimeType != null) {
                  request.files.add(await http.MultipartFile.fromPath(
                    element.key,
                    element.file.path,
                    contentType: MediaType.parse(mimeType),
                  ));
               }
            }
          }
        }

        request.headers.addAll(headers ?? mainHeaders);
        http.StreamedResponse streamedResponse = await request.send();
        final content = await streamedResponse.stream.bytesToString();

        return http.Response(
            content, streamedResponse.statusCode,
            headers: streamedResponse.headers,
            request: streamedResponse.request,
            reasonPhrase: streamedResponse.reasonPhrase);
      });

      return handleResponse(response, uri);
    } catch (e) {
      return const Response(statusCode: 1, statusText: somethingWentWrong);
    }
  }

  static Future<Response> deleteData(String uri, {Map<String, String>? headers, dynamic body}) async {
    try {
      http.Response response = await _invokeWithRetry(() async {
        String token = await TokenManager.getAccessToken();
        var mainHeaders = {
          'Content-Type': 'application/json',
          'Authorization': token
        };

        debugPrint('====> API Call: $uri\nHeader: ${headers ?? mainHeaders}');
        debugPrint('====> API Body: $body');

        return await client.delete(
          Uri.parse(ApiUrl.baseUrl + uri),
          headers: headers ?? mainHeaders,
          body: body,
        ).timeout(const Duration(seconds: timeoutInSeconds));
      });

      return handleResponse(response, uri);
    } catch (e) {
      return const Response(statusCode: 1, statusText: somethingWentWrong);
    }
  }

  // ================= WRAPPER METHODS WITH AUTO REFRESH =================
  // static Future<Response> getWithRefresh(String uri, {Map<String, dynamic>? query, Map<String, String>? headers}) async {
  //   Response response = await getData(uri, query: query, headers: headers);
  //
  //   if (response.statusCode == 401) {
  //     bool refreshed = await Get.find<AuthController>().refreshAccessToken();
  //     if (refreshed) {
  //       response = await getData(uri, query: query, headers: headers);
  //     }
  //   }
  //
  //   return response;
  // }

  // static Future<Response> postWithRefresh(String uri, dynamic body, {Map<String, String>? headers, bool isContentType = true}) async {
  //   Response response =
  //   await postData(uri, body, headers: headers, isContentType: isContentType);
  //
  //   if (response.statusCode == 401) {
  //     bool refreshed = await Get.find<AuthController>().refreshAccessToken();
  //     if (refreshed) {
  //       response =
  //       await postData(uri, body, headers: headers, isContentType: isContentType);
  //     }
  //   }
  //
  //   return response;
  // }

  // static Future<Response> patchWithRefresh(String uri, dynamic body, {Map<String, String>? headers, bool isContentType = true}) async {
  //   Response response =
  //   await patchData(uri, body, headers: headers, isContentType: isContentType);
  //
  //   if (response.statusCode == 401) {
  //     bool refreshed = await Get.find<AuthController>().refreshAccessToken();
  //     if (refreshed) {
  //       response =
  //       await patchData(uri, body, headers: headers, isContentType: isContentType);
  //     }
  //   }
  //
  //   return response;
  // }

  // static Future<Response> putWithRefresh(String uri, dynamic body, {Map<String, String>? headers}) async {
  //   Response response = await putData(uri, body, headers: headers);
  //
  //   if (response.statusCode == 401) {
  //     bool refreshed = await Get.find<AuthController>().refreshAccessToken();
  //     if (refreshed) {
  //       response = await putData(uri, body, headers: headers);
  //     }
  //   }
  //
  //   return response;
  // }

  static Response handleResponse(http.Response response, String uri) {
    dynamic body;
    try {
      body = jsonDecode(response.body);
    } catch (e) {
      debugPrint(e.toString());
    }
    Response response0 = Response(
      body: body ?? response.body,
      bodyString: response.body.toString(),
      request: Request(
          headers: response.request!.headers,
          method: response.request!.method,
          url: response.request!.url),
      headers: response.headers,
      statusCode: response.statusCode,
      statusText: response.reasonPhrase,
    );

    if (response0.statusCode != 200 &&
        response0.body != null &&
        response0.body is! String) {
      ErrorResponse errorResponse = ErrorResponse.fromJson(response0.body);
      response0 = Response(
          statusCode: response0.statusCode,
          body: response0.body,
          statusText: errorResponse.message);

      // if(_response.body.toString().startsWith('{errors: [{code:')) {
      //   ErrorResponse _errorResponse = ErrorResponse.fromJson(_response.body);
      //   _response = Response(statusCode: _response.statusCode, body: _response.body, statusText: _errorResponse.errors[0].message);
      // }else if(_response.body.toString().startsWith('{message')) {
      //   _response = Response(statusCode: _response.statusCode, body: _response.body, statusText: _response.body['message']);
      // }
      // response0 = Response(
      //   statusCode: response0.statusCode,
      //   body: response0.body,
      // );
    } else if (response0.statusCode != 200 && response0.body == null) {
      response0 = const Response(statusCode: 0, statusText: somethingWentWrong);
    }

    debugPrint(
        '====> API Response: [${response0.statusCode}] $uri\n${response0.body}');
    // log.e("Handle Response error} ");
    return response0;
  }
}

class MultipartBody {
  String key;
  File file;

  MultipartBody(this.key, this.file);
}

class MultipartListBody {
  String key;
  String value;
  MultipartListBody(this.key, this.value);
}

class ErrorResponse {
  final String? status;
  final int? statusCode;
  final String? message;

  ErrorResponse({
    this.status,
    this.statusCode,
    this.message,
  });

  factory ErrorResponse.fromJson(Map<String, dynamic> json) => ErrorResponse(
    status: json["status"],
    statusCode: json["statusCode"],
    message: json["message"],
  );
}

