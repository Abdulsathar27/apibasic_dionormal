import 'package:dio/dio.dart';
import 'package:dioproject1/models/users_models.dart';


class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.escuelajs.co/api/v1/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10), 
      headers: {
        'Accept': 'application/json',
        'User-Agent': 'FlutterApp/1.0',
      },
    ),
  );

  Future<List<UsersModels>> fetchUsers() async {
    try {
      final response = await dio.get('users');

      print('STATUS CODE: ${response.statusCode}');
      print('DATA LENGTH: ${(response.data as List).length}');

      if (response.statusCode == 200) {
        List<dynamic> jsonData = response.data;
        
        final limitedData = jsonData.take(5).toList();
        return limitedData.map((user) => UsersModels.fromJson(user)).toList();
      } else {
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } on DioException catch (e) {
      
      if (e.response != null) {
        print('Dio Error: ${e.response?.statusCode}');
        print('Response Data: ${e.response?.data}');
      } else {
        print('Dio Error: ${e.message}');
      }
      throw Exception('Dio error: $e');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
