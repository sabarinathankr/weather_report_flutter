import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/WeatherModel.dart';
import '../utils/common_utils.dart';

enum RequestType { GET, POST, PUT, DELETE }

enum Status { LOADING, COMPLETED, ERROR }

const String baseUrl = 'http://api.weatherapi.com/v1';

class ApiService {
  Future<ApiResult<T>> sendRequest<T>({
    required String endpoint,
    required RequestType type,
    Map<String, dynamic>? bodyParams,
    Map<String, String>? headers,
    Map<String, String>? queryParams,
  }) async {
    Uri url = Uri.parse('$baseUrl$endpoint');

    if (queryParams != null && queryParams.isNotEmpty) {
      url = url.replace(queryParameters: {
        ...url.queryParameters,
        ...queryParams,
      });
    }

    final defaultHeaders = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      ...?headers,
    };

    try {
      http.Response response;
      switch (type) {
        case RequestType.POST:
          response = await http.post(url, headers: defaultHeaders, body: jsonEncode(bodyParams));
          break;
        case RequestType.PUT:
          response = await http.put(url, headers: defaultHeaders, body: jsonEncode(bodyParams));
          break;
        case RequestType.DELETE:
          response = await http.delete(url, headers: defaultHeaders);
          break;
        case RequestType.GET:
        default:
          response = await http.get(url, headers: defaultHeaders);
      }

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return ApiResult.completed(jsonData as T);
      }
      return ApiResult.error('Unexpected error');
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }
}



class ApiResult<T> {
  Status? status;
  T? data;
  String? message;

  ApiResult(this.status, this.data, this.message);

  ApiResult.loading() : status = Status.LOADING;

  ApiResult.completed(this.data) : status = Status.COMPLETED;

  ApiResult.error(this.message) : status = Status.ERROR;

  @override
  String toString() {
    return "Status : $status \n Message : $message \n Data : $data";
  }
}
