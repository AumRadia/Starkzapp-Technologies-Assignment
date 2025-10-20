import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/error/failures.dart';
import '../models/user_model.dart';

abstract class RandomUserApi {
  Future<List<UserModel>> fetchUsers();
}

class RandomUserApiImpl implements RandomUserApi {
  final Dio _dio;

  RandomUserApiImpl({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: ApiConstants.baseUrl,
                connectTimeout: ApiConstants.timeout,
                receiveTimeout: ApiConstants.timeout,
              ),
            );

  @override
  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await _dio.get(
        '',
        queryParameters: {
          'results': ApiConstants.resultsCount,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final results = data['results'] as List;
        
        return results
            .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerFailure('Server returned status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw const ServerFailure('Request timeout. Please try again.');
      } else if (e.type == DioExceptionType.connectionError) {
        throw const NetworkFailure();
      } else {
        throw ServerFailure(e.message ?? 'An error occurred while fetching data');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: ${e.toString()}');
    }
  }
}
