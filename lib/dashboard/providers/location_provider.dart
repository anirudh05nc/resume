import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume/services/location_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'location_provider.g.dart';

@riverpod
class Location extends _$Location{

  @override
  Future<Position> build() async{
    return await getLocation();
  }

  Future<Position> getLocation() async {
    return await LocationService.getCurrentLocation();
  }
}