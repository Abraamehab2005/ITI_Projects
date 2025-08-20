import 'package:flutter/material.dart';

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
