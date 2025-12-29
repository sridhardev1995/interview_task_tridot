import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();
  Future<Response> getFecthPost(String baseUrl)async{
    return await _dio.get(baseUrl);
  }
}