import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_exceptions.freezed.dart';

@freezed
abstract class NetworkExceptions with _$NetworkExceptions {
  const factory NetworkExceptions.requestCancelled() = RequestCancelled;

  const factory NetworkExceptions.unauthorizedRequest(
      String reason, bool isUnauthorizedRequest) = UnauthorizedRequest;

  const factory NetworkExceptions.badRequest() = BadRequest;

  const factory NetworkExceptions.notFound(String reason) = NotFound;

  const factory NetworkExceptions.methodNotAllowed() = MethodNotAllowed;

  const factory NetworkExceptions.notAcceptable() = NotAcceptable;

  const factory NetworkExceptions.requestTimeout() = RequestTimeout;

  const factory NetworkExceptions.sendTimeout() = SendTimeout;

  const factory NetworkExceptions.conflict() = Conflict;

  const factory NetworkExceptions.internalServerError() = InternalServerError;

  const factory NetworkExceptions.notImplemented() = NotImplemented;

  const factory NetworkExceptions.serviceUnavailable() = ServiceUnavailable;

  const factory NetworkExceptions.noInternetConnection() = NoInternetConnection;

  const factory NetworkExceptions.formatException() = FormatException;

  const factory NetworkExceptions.unableToProcess() = UnableToProcess;

  const factory NetworkExceptions.defaultError(String error) = DefaultError;

  const factory NetworkExceptions.unexpectedError() = UnexpectedError;

  static NetworkExceptions getDioException(
    error,
    stacktrace, {
    bool useErrorCode = false,
  }) {
    debugPrint(error.toString() + stacktrace.toString());
    if (error is Exception) {
      try {
        late NetworkExceptions networkExceptions;
        if (error is DioException) {
          switch (error.type) {
            case DioExceptionType.cancel:
              networkExceptions = const NetworkExceptions.requestCancelled();
              break;
            case DioExceptionType.connectionTimeout:
              networkExceptions = const NetworkExceptions.requestTimeout();
              break;
            case DioExceptionType.unknown:
              networkExceptions =
                  const NetworkExceptions.noInternetConnection();
              break;
            case DioExceptionType.receiveTimeout:
              networkExceptions = const NetworkExceptions.sendTimeout();
              break;
            case DioExceptionType.badResponse:
              switch (error.response?.statusCode) {
                case 400:
                  networkExceptions = NetworkExceptions.unauthorizedRequest(
                    useErrorCode
                        ? useTimeStamp.contains(
                            '${error.response?.data['error_code']}',
                          )
                            ? '${error.response?.data['data']['next_ts']}'
                            : '${error.response?.data['error_code']}'
                        : "${error.response?.data['message']}",
                    true,
                  );
                  break;
                case 401:
                  networkExceptions = NetworkExceptions.unauthorizedRequest(
                    useErrorCode
                        ? useTimeStamp.contains(
                            '${error.response?.data['error_code']}',
                          )
                            ? '${error.response?.data['data']['next_ts']}'
                            : '${error.response?.data['error_code']}'
                        : "${error.response?.data['message']}",
                    true,
                  );
                  break;
                case 403:
                  networkExceptions = NetworkExceptions.unauthorizedRequest(
                    useErrorCode
                        ? useTimeStamp.contains(
                            '${error.response?.data['error_code']}',
                          )
                            ? '${error.response?.data['data']['next_ts']}'
                            : '${error.response?.data['error_code']}'
                        : "${error.response?.data['message']}",
                    true,
                  );
                  break;
                case 404:
                  networkExceptions = NetworkExceptions.notFound(
                    useErrorCode
                        ? useTimeStamp.contains(
                            '${error.response?.data['error_code']}',
                          )
                            ? '${error.response?.data['data']['next_ts']}'
                            : '${error.response?.data['error_code']}'
                        : "${error.response?.data['message']}",
                  );
                  break;
                case 409:
                  networkExceptions = const NetworkExceptions.conflict();
                  break;
                case 408:
                  networkExceptions = const NetworkExceptions.requestTimeout();
                  break;
                case 500:
                  networkExceptions =
                      const NetworkExceptions.internalServerError();
                  break;
                case 503:
                  networkExceptions =
                      const NetworkExceptions.serviceUnavailable();
                  break;
                default:
                  networkExceptions = NetworkExceptions.defaultError(
                    useErrorCode
                        ? useTimeStamp.contains(
                            '${error.response?.data['error_code']}',
                          )
                            ? '${error.response?.data['data']['next_ts']}'
                            : '${error.response?.data['error_code']}'
                        : "${error.response?.data['message']}",
                  );
              }
              break;
            case DioErrorType.sendTimeout:
              networkExceptions = const NetworkExceptions.sendTimeout();
              break;
            case DioExceptionType.badCertificate:
              // TODO: Handle this case.
              break;
            case DioExceptionType.connectionError:
              // TODO: Handle this case.
              break;
          }
        } else if (error is SocketException) {
          networkExceptions = const NetworkExceptions.noInternetConnection();
        } else {
          networkExceptions = const NetworkExceptions.unexpectedError();
        }
        return networkExceptions;
      } on FormatException {
        return const NetworkExceptions.formatException();
      } catch (_) {
        return const NetworkExceptions.unexpectedError();
      }
    } else {
      if (error.toString().contains("is not a subtype of")) {
        return const NetworkExceptions.unableToProcess();
      } else {
        return const NetworkExceptions.unexpectedError();
      }
    }
  }

  static String getErrorMessage(NetworkExceptions error) {
    var errorMessage = "";
    error.when(notImplemented: () {
      errorMessage = 'Not Implemented';
    }, requestCancelled: () {
      errorMessage = 'Request Cancelled';
    }, internalServerError: () {
      errorMessage = 'Internal Server Error';
    }, notFound: (String reason) {
      errorMessage = reason;
    }, serviceUnavailable: () {
      errorMessage = "Service Unavailable";
    }, methodNotAllowed: () {
      errorMessage = "Method Not Allowed";
    }, badRequest: () {
      errorMessage = "Bad request";
    }, unauthorizedRequest: (String error, bool isUnauthorizedRequest) {
      errorMessage = error.toLowerCase().contains('badrequest:')
          ? error.split('BadRequest: ').last
          : error;
    }, unexpectedError: () {
      errorMessage = "Unexpected Error";
    }, requestTimeout: () {
      errorMessage = "Request Timeout";
    }, noInternetConnection: () {
      errorMessage = "No Internet Connection";
    }, conflict: () {
      errorMessage = "Conflict";
    }, sendTimeout: () {
      errorMessage = "Send Timeout";
    }, unableToProcess: () {
      errorMessage = "Unable To Process";
    }, defaultError: (String error) {
      errorMessage = error.toLowerCase().contains('badrequest:')
          ? error.split('BadRequest: ').last
          : error;
    }, formatException: () {
      errorMessage = 'Unexpected Error';
    }, notAcceptable: () {
      errorMessage = 'Not Acceptable';
    });
    return errorMessage;
  }

  static bool? getIsUnauthorizedRequest(NetworkExceptions error) {
    return error.whenOrNull(
      unauthorizedRequest: (reason, isUnauthorizedRequest) {
        return isUnauthorizedRequest;
      },
    );
  }
}

List<String> useTimeStamp = [
  'EMAIL_COOLDOWN_REACHED',
  'EMAIL_LIMIT_EXCEEDED',
];
