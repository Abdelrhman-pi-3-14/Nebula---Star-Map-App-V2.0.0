// data/services/remote/hubble_service.dart
import 'package:dio/dio.dart';
import 'package:nebula/data/remote/hubble_images.dart';
import 'package:nebula/data/services/network/dio_client.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class HubbleService {
  final Dio _dio = DioClient().dio;
  final String? _baseUrl = dotenv.env['HUBBLE_IMAGES_BASE_URL'];

  Future<List<HubblePhotoModel>> fetchHubblePhotos() async {
    try {
      final response = await _dio.get(_baseUrl!);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['results'];

        return data
            .map((e) => HubblePhotoModel.fromJson(e))
            .toList();
      } else {
        throw Exception('Failed to load Hubble photos');
      }
    } catch (e) {
      throw Exception('Error fetching Hubble photos: $e');
    }
  }
}