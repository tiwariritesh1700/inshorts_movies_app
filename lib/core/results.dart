import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';


class Failure {
  final String message;
  final int? code;
  final String? errorType;
  final dynamic data;

  Failure({
    required this.message,
    this.code,
    this.errorType,
    this.data,
  });

  /// Create a Failure from DioException
  factory Failure.from(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return Failure(message: "Connection timeout. Please try again.");
      case DioExceptionType.sendTimeout:
        return Failure(message: "Send timeout. Please try again.");
      case DioExceptionType.receiveTimeout:
        return Failure(message: "Receive timeout. Please try again.");
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final statusMessage = e.response?.statusMessage ?? 'Bad response';
        return Failure(
          message: "Server error: $statusMessage",
          code: statusCode,
          data: e.response?.data,
        );
      case DioExceptionType.cancel:
        return Failure(message: "Request cancelled by user.");
      case DioExceptionType.connectionError:
        return Failure(message: "No internet connection. Please check your network.");
      default:
        return Failure(message: e.message ?? "Unexpected error occurred.");
    }
  }

  @override
  String toString() => 'Failure(code: $code, message: $message)';
}

class ResultError {
  final int? code;
  final String message;
  final dynamic details;

  ResultError({
    required this.message,
    this.code,
    this.details,
  });

  factory ResultError.fromJson(Map<String, dynamic> json) {
    return ResultError(
      code: json['status_code'] as int?,
      message: json['status_message'] as String? ?? 'Unknown error occurred',
      details: json,
    );
  }

  @override
  String toString() => 'ResultError(code: $code, message: $message)';
}


enum Status { loading, success, rejected, fail }

abstract class Result<T> extends Equatable {
  const Result._(this.status);
  final Status status;

  const factory Result.loading({bool isLoading}) = Loading<T>;
  const factory Result.success(T data) = Success<T>;
  const factory Result.rejected(ResultError error) = Rejected<T>;
  const factory Result.error(Failure failure) = Fail<T>;
}


class Loading<T> extends Result<T> {
  const Loading({this.isLoading = true}) : super._(Status.loading);
  final bool isLoading;

  @override
  List<Object?> get props => [isLoading];
}

class Success<T> extends Result<T> {
  const Success(this.data) : super._(Status.success);
  final T data;

  @override
  List<Object?> get props => [data];
}

class Rejected<T> extends Result<T> {
  const Rejected(this.error) : super._(Status.rejected);
  final ResultError error;

  @override
  List<Object?> get props => [error];
}

class Fail<T> extends Result<T> {
  const Fail(this.failure) : super._(Status.fail);
  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

extension ResultX<T> on Result<T> {
  bool get isLoading => status == Status.loading;
  bool get isSuccess => status == Status.success;
  bool get isRejected => status == Status.rejected;
  bool get isFail => status == Status.fail;

  T? get dataOrNull => this is Success<T> ? (this as Success<T>).data : null;
}


Result<T> handleError<T>(dynamic error) {
  if (error is DioException) {
    return Result.error(Failure.from(error));
  } else if (error is ResultError) {
    return Result.rejected(error);
  } else {
    return Result.error(Failure(message: error.toString()));
  }
}

extension ResultWhen<T> on Result<T> {
  void when({
    required Function(T data) success,
    required Function(ResultError error) rejected,
    required Function(Failure failure) error,
  }) {
    switch (status) {
      case Status.success:
        success((this as Success<T>).data);
        break;
      case Status.rejected:
        rejected((this as Rejected<T>).error);
        break;
      case Status.fail:
        error((this as Fail<T>).failure);
        break;
      default:
        break;
    }
  }
}
