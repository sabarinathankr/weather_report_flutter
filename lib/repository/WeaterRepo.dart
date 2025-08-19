import 'package:weather_report/utils/common_utils.dart';

import '../models/WeatherModel.dart';
import '../network/network_api_service.dart';
class WeatherRepo {
  final ApiService _apiService = ApiService();

  Future<ApiResult<WeatherModel>> fetchWeatherDetails(String location) async {
    try {
      final response = await _apiService.sendRequest<Map<String, dynamic>>(
        endpoint: '/current.json',
        type: RequestType.GET, // GET is correct for fetching weather
        queryParams: {
          'key': '72737972f61f4718a0a110142251208',
          'q': location,
          'aqi': 'yes',
        },
      );

      if (response.status == Status.COMPLETED && response.data != null) {
        final weather = WeatherModel.fromJson(response.data!);
        return ApiResult.completed(weather);
      }
      return ApiResult.error('Unexpected error');
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }
}

