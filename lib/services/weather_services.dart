import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:task4/models/weather_model.dart';


class WeatherServices {
  final Dio dio;
  final baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = 'afc2bd95abf44a0faec180750251608';
  WeatherServices(this.dio);
  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
     try {
      Response response = await dio
          .get('$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1');
      WeatherModel weatherModel = WeatherModel.fromJson(response. data);
      return weatherModel;
    } on DioException catch (e) {
      final String errMessage = e.response?.data['error']['message'] ??
          'opss  there  was an error ,try later';
      throw Exception(errMessage);
    } catch (e) {
      log(e.toString());
      throw Exception('opps there was an error , try later pleas');
    }
  }
}
