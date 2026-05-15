// data/services/remote/constilation_service.dart
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:nebula/data/remote/constaltions_model.dart';
import 'package:nebula/data/services/network/dio_client.dart';

class ConstellationsService {
  final Dio dio = DioClient().dio;
  final String? _baseUrl = dotenv.env['CONSTILATIONS_BASE_URL'];

  Future<List<ConstellationModel>> fetchConstellations() async {
    try {
      final response = await dio.get(_baseUrl!);
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['results'];
        return data
            .map<ConstellationModel>(
              (json) => ConstellationModel.fromJson(json),
            )
            .toList();
      } else {
        throw Exception('Failed to load constellations');
      }
    } catch (e) {
      throw Exception('Error fetching constilations: $e');
    }
  }
}
