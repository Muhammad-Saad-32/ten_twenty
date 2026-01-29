import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DioClient {
  static final String _apiKey = dotenv.get('TMDB_API_KEY', fallback: '');
  static const String baseUrlImages = 'https://image.tmdb.org/t/p/w500';
  final Dio dio = Dio(BaseOptions(
    baseUrl: 'https://api.themoviedb.org/3/',
    queryParameters: {'api_key': _apiKey},
  ));
}