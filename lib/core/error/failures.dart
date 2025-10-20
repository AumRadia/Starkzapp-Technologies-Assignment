abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure(String message) : super(message);
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super('No internet connection. Please check your network and try again.');
}

class CacheFailure extends Failure {
  const CacheFailure() : super('Failed to load cached data');
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure() : super('An unexpected error occurred. Please try again.');
}
