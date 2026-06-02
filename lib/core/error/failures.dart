import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

class Failure extends Equatable {
  const Failure({String? message, this.details})
      : message = message ?? details ?? 'Произошла ошибка';

  final String message;
  final String? details;

  factory Failure.fromException(Object exception) {
    if (exception is Failure) return exception;

    if (exception is DioException) {
      final data = exception.response?.data;
      if (data is Map<String, dynamic> && data['message'] is String) {
        return Failure(message: data['message'] as String);
      }
      return Failure(message: exception.message ?? 'Ошибка сети');
    }

    return Failure(message: exception.toString());
  }

  @override
  List<Object?> get props => [message, details];
}
