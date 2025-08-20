import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task4/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:task4/models/weather_model.dart';
import 'package:task4/services/weather_services.dart';

class GetWeatherCubit extends Cubit<WeatherStates> {
  // ignore: use_super_parameters
  GetWeatherCubit() : super(WeatherInitialState());
   WeatherModel? weatherModel;
  getWeather({required String cityName}) async {
    try {
      weatherModel =
          await WeatherServices(Dio()).getCurrentWeather(cityName: cityName);
      emit(WeatherLoadedState(weatherModel!));
    } catch (e) {
      emit(
        WeatherFailureState(
          e.toString(),
        ),
      );
    }
  }
}
