// data/services/remote/nasa_pic_of_day.dart
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:nebula/data/remote/nasa_api_model.dart';
import 'package:nebula/data/services/network/dio_client.dart';

class NasaPicOfDay {
  final Dio _dio = DioClient().dio;
  final baseUrl = dotenv.env['NASA_PIC_OF_THE_DAY_BASEURL'];
  final apiKey = dotenv.env['NASA_PIC_OF_THE_DAY_API_KEY'];

  String get url => "$baseUrl?api_key=$apiKey";
  Future<ApodModel> fetchPicOfDay() async {
    try {
      final response = await _dio.get(url);
      if (response.statusCode == 200) {
        return response.data != null
            ? ApodModel.fromJson(response.data)
            : throw Exception('Invalid data received');
      } else {
        throw Exception('Failed to load NASA Picture of the Day');
      }
    } catch (e) {
      throw Exception('Error fetching NASA Picture of the Day: $e');
    }
  }
}
