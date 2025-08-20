import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task4/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:task4/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:task4/auth/auth_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await FirebaseAuth.instance.signOut();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GetWeatherCubit(),
        ),
      ],
      child: BlocBuilder<GetWeatherCubit, WeatherStates>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primaryColor: getThemeColor(
                BlocProvider.of<GetWeatherCubit>(context)
                    .weatherModel
                    ?.weatherCondition,
              ),
            ),
            home: const AuthWrapper(),
          );
        },
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) return Colors.blue;
  switch (condition) {
    case 'Sunny':
      return Colors.orange;
    case 'Clear':
      return Colors.deepOrange;
    case 'Partly cloudy':
      return Colors.blueGrey;
    case 'Cloudy':
      return Colors.grey;
    case 'Overcast':
      return Colors.blueGrey;
    case 'Mist':
      return Colors.teal;
    case 'Patchy rain possible':
    case 'Light rain':
    case 'Patchy light rain':
      return Colors.lightBlue;
    case 'Moderate rain':
    case 'Moderate rain at times':
      return Colors.blue;
    case 'Heavy rain':
    case 'Heavy rain at times':
      return Colors.indigo;
    case 'Patchy snow possible':
    case 'Light snow':
    case 'Patchy light snow':
      return Colors.lightBlue;
    case 'Moderate snow':
    case 'Patchy moderate snow':
      return Colors.blue;
    case 'Heavy snow':
    case 'Patchy heavy snow':
      return Colors.blueGrey;
    case 'Blizzard':
      return Colors.grey;
    case 'Fog':
    case 'Freezing fog':
      return Colors.grey;
    case 'Thundery outbreaks possible':
    case 'Patchy light rain with thunder':
    case 'Moderate or heavy rain with thunder':
      return Colors.purple;
    case 'Ice pellets':
    case 'Light showers of ice pellets':
    case 'Moderate or heavy showers of ice pellets':
      return Colors.cyan;
    case 'Light drizzle':
    case 'Patchy light drizzle':
      return Colors.lightGreen;
    case 'Freezing drizzle':
    case 'Heavy freezing drizzle':
      return Colors.cyan;
    case 'Light freezing rain':
    case 'Moderate or heavy freezing rain':
      return Colors.blueGrey;
    case 'Light sleet':
    case 'Moderate or heavy sleet':
      return Colors.cyan;
    default:
      return Colors.blue;
  }
}
