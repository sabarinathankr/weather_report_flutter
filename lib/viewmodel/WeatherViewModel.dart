import 'package:flutter/cupertino.dart';
import 'package:weather_report/repository/WeaterRepo.dart';
import 'package:weather_report/utils/common_utils.dart';

import '../models/WeatherModel.dart';
import '../network/network_api_service.dart';

class WeatherViewmodel extends ChangeNotifier {
  final _myRepo = WeatherRepo();

  ApiResult<WeatherModel> weatherReport = ApiResult.loading();

  void _setWeatherReport(ApiResult<WeatherModel> response) {
    weatherReport = response;
    notifyListeners();
  }

  Future<void> fetchWeather(String location) async {
    _setWeatherReport(ApiResult.loading());
    _myRepo.fetchWeatherDetails(location)
        .then((value) => _setWeatherReport(value))
        .onError((error, stackTrace) =>
        _setWeatherReport(ApiResult.error(error.toString())));
  }
}
