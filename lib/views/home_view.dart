import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task4/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:task4/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:task4/utils/theme_helper.dart';
import 'package:task4/views/search_view.dart';
import 'package:task4/widgets/no_weather_body.dart';
import 'package:task4/widgets/weather_info_body.dart';


class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.blue,
      //   actions: [
      //     IconButton(
      //       onPressed: () {
      //         Navigator.of(context).push(
      //           MaterialPageRoute(
      //             builder: (context) {
      //               return SearchView();
      //             },
      //           ),
      //         );
      //       },
      //       icon: Icon(
      //         Icons.search,
      //         size: 30,
      //         color: Colors.white,
      //       ),
      //     ),
      //   ],
      //   title: const Text(
      //     'Weather App',
      //     style: TextStyle(
      //       color: Colors.black,
      //     ),
      //   ),
      // ),
      body: BlocBuilder<GetWeatherCubit, WeatherStates>(
        builder: (context, state) {
          Color appBarColor = Colors.blue;
          if (state is WeatherLoadedState) {
            appBarColor = getThemeColor(state.weatherModel.weatherCondition);
          }

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: appBarColor,
              title: const Text(
                'Weather App',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              iconTheme: const IconThemeData(
                color: Colors.white,
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return SearchView();
                        },
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.search,
                    color: Colors.white,
                  ),
                )
              ],
            ),
            body: state is WeatherLoadedState
                ? WeatherInfoBody(weathre: state.weatherModel)
                : NoWeatherBody(),
          );
        },
      ),
    );
  }
}
