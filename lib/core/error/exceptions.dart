// TODO: Define Exceptions
import 'package:e_coommerce/shared/models/error_model.dart';

class ServerException implements Exception {
  final ErrorMessageModel errorMessageModel;

  ServerException(this.errorMessageModel);
}
