import 'package:equatable/equatable.dart';

class ErrorMessageModel extends Equatable {
  final String message;
  final String statusCode;

  const ErrorMessageModel({required this.message, required this.statusCode});

  factory ErrorMessageModel.fromJson(Map<String, dynamic> json) {
    return ErrorMessageModel(
      message: json['message'],
      statusCode: json['statusMsg'],
    );
  }

  @override
  List<Object?> get props => [message, statusCode];

  Map<String, dynamic> toJson() {
    return {'message': message, 'statusCode': statusCode};
  }
}
