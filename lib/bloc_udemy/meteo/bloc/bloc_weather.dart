import 'dart:async';

import 'package:course_widget/bloc_udemy/meteo/bloc/bloc.dart';
import 'package:course_widget/bloc_udemy/meteo/model/weather_model.dart';
import 'package:course_widget/bloc_udemy/meteo/services/api_service.dart';
import 'package:geolocator/geolocator.dart';

class BlocWeather extends Bloc {
  final StreamController<Weather> _weatherController = StreamController<Weather>();
  Sink<Weather> get sink => _weatherController.sink;
  Stream<Weather> get stream => _weatherController.stream;

  getWeather(Position position) async {
    final Weather weather = await ApiService(position: position).callAPI();
    sink.add(weather);
  }

  @override
  dispose() {
    _weatherController.close();
  }
}
