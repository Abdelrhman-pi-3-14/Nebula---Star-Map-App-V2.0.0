// data/services/remote/solar_system_services.dart
import 'package:dio/dio.dart';
import 'package:nebula/data/remote/solar_system/solar_system_model.dart';
import 'package:nebula/data/services/network/dio_client.dart';
import 'dart:developer' as developer;

class SolarSystemServices {
  /// Simulates fetching solar system data from a remote source.
  Dio dio = DioClient().dio;

  Future<List<SolarSystemModel>> fetchSolarSystemData() async {
    try {
      final response = await dio.get(
        'https://api.le-systeme-solaire.net/rest/bodies/',
        options: Options(
          headers: {'Authorization': 'Bearer ab996261-fe3a-4424-aac7-b509e8a28fcb'},
        ),
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        print(response.data['bodies'].length);
        return data.map((json) => SolarSystemModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load solar system data');
      }
    } catch (e) {
      throw Exception('Error fetching solar system data: $e');
    }
  }
}
