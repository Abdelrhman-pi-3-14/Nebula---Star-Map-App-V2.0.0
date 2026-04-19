// data/services/remote/constilation_service.dart
import 'package:dio/dio.dart';
import 'package:nebula/data/remote/constaltions_model.dart';
import 'package:nebula/data/services/network/dio_client.dart';

class ConstilationService {


Dio dio = DioClient().dio;

  Future<List<ConstellationModel>> fetchConstilations() async {
    try {
      final response = await dio.get(
        "https://www.datastro.eu/api/explore/v2.1/catalog/datasets/88-constellations/records?limit=88",
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['bodies'];
        return data.map<ConstellationModel>((json) => ConstellationModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load constilations');
      }
    } catch (e) {
      throw Exception('Error fetching constilations: $e');
    }
  }
}