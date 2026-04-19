// data/services/remote/nasa_pic_of_day.dart
// import 'package:dio/dio.dart';
// import 'package:nebula/data/services/network/dio_client.dart';

// class NasaPicOfDay {


// final Dio _dio = DioClient().dio;

//   Future<ImageModel> fetchNasaPicOfDay() async {
//     try {
//       final response = await _dio.get(
//         'https://api.nasa.gov/planetary/apod?api_key=DEMO_KEY',
//       );
//       if (response.statusCode == 200) {
//         return ImageModel.fromJson(response.data);
//       } else {
//         throw Exception('Failed to load NASA picture of the day');
//       }
//     } catch (e) {
//       throw Exception('Error fetching NASA picture of the day: $e');
//     }
//   }

// }