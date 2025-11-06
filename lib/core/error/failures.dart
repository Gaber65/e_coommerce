// TODO: Define Failures
import 'package:equatable/equatable.dart';
import '../../shared/models/error_model.dart';

abstract class Failure extends Equatable {
  final ErrorMessageModel error;

  const Failure(this.error);

  @override
  List<Object> get props => [error];
}

class ServerFailure extends Failure {
  const ServerFailure(super.error);
}
