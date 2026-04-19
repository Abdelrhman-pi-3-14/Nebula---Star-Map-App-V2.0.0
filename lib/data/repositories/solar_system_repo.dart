// data/repositories/solar_system_repo.dart
import 'package:nebula/data/remote/solar_system/solar_system_model.dart';
import 'package:nebula/data/services/remote/solar_system_services.dart';

class SolarSystemRepo {

  final SolarSystemServices _services = SolarSystemServices();


Future<List<SolarSystemModel>> getAllBodies() async {
    return await _services.fetchSolarSystemData();
  }

 

}