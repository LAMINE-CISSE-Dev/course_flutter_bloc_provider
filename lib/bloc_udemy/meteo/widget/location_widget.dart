import 'package:course_widget/bloc_udemy/meteo/bloc/bloc_location.dart';
import 'package:course_widget/bloc_udemy/meteo/bloc/bloc_provider.dart';
import 'package:course_widget/bloc_udemy/meteo/bloc/bloc_weather.dart';
import 'package:course_widget/bloc_udemy/meteo/services/api_service.dart';
import 'package:course_widget/bloc_udemy/meteo/widget/weather_widget.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LocationWidget extends StatelessWidget {
  const LocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<BlocLocation>(context);
    return StreamBuilder<Position>(
      stream: bloc?.stream,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          ApiService(position: snapshot.data!).callAPI();
        }
        return (snapshot.hasData)
            ? BlocProvider(
             bloc: BlocWeather(),
             child: WeatherWidget(position: snapshot.data!))
            : Center(child: CircularProgressIndicator());
      },
    );
  }
}
