import 'package:networsys_task/core/utils/api_end_point.dart';
import 'package:networsys_task/domain/repositories/auth_repository.dart';

import '../../core/network/dio_client.dart';

class AuthRepositoryImpl implements AuthRepository {
  final DioClient dioClient;

  AuthRepositoryImpl(this.dioClient);

  @override
  Future<String> login(String email, String password) async {
    try {
      final response = await dioClient.dio.post(
        ApiEndPoint.login,
        data: {
          "email": email,
          "password": password,
        },
      );
      
      if (response.data != null && response.data['token'] != null) {
        return response.data['token'];
      } else {
        throw Exception("Invalid response from server");
      }
    } catch (e) {
      rethrow;
    }
  }
}
