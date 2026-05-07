import 'package:course_widget/bloc_udemy/meteo/bloc/bloc_location.dart';
import 'package:course_widget/bloc_udemy/meteo/bloc/bloc_provider.dart';
import 'package:course_widget/bloc_udemy/meteo/widget/location_widget.dart';
import 'package:flutter/material.dart';

class MeteoPage extends StatelessWidget {
  const MeteoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ma Météo Bloc"),
        elevation: 7,
        ),
      body: BlocProvider<BlocLocation>(
        bloc: BlocLocation(),
        child: LocationWidget(),
      )
    );
  }
}