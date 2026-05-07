import 'package:course_widget/bloc_udemy/meteo/bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:geolocator/geolocator.dart';

class BlocLocation extends Bloc {
  final StreamController<Position> _positionController =
      StreamController<Position>();
  Sink<Position> get sink => _positionController.sink;
  Stream<Position> get stream => _positionController.stream;

  // Obtenir l'autorisation de l'utilisateur
  Future<bool> _locationPermission() async {
    //  -----------------------------
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;
    LocationPermission permission = await Geolocator.checkPermission();
    //  -----------------------------
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {}
    }
    //  -----------------------------
    if (permission == LocationPermission.deniedForever) return false;
    return true;
  }

  // Récupérer la position
  getCurrentPosition() async {
    final hasPermission = await _locationPermission();
    if (!hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position positon) {
          sink.add(positon);
        })
        .catchError((e) {
          debugPrint(e);
        });
  }

  BlocLocation() {
    getCurrentPosition();
  }

  @override
  dispose() {
    _positionController.close();
  }
}
