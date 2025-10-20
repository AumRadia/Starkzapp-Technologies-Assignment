import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../data_sources/random_user_api.dart';

class UserRepositoryImpl implements UserRepository {
  final RandomUserApi apiService;

  UserRepositoryImpl({required this.apiService});

  @override
  Future<Either<Failure, List<UserEntity>>> getUsers() async {
    try {
      final users = await apiService.fetchUsers();
      final entities = users.map((model) => model.toEntity()).toList();
      return Right(entities);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return const Left(UnexpectedFailure());
    }
  }
}
