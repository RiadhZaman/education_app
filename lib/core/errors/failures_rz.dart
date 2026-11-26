import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:equatable/equatable.dart';

abstract class FailureRz extends Equatable {

  FailureRz({required this.message, required this.statusCode})
      : assert(   /* This 'assert' Method is use because this class take dynamic
          type of statusCode. So if we pass any type of data which is not
          int or String type then it will give the following string as
          AssertionError.*/

        /* assert() is a Dart debugging tool used to verify conditions that are
           expected to be true during development. The assert statement takes a
           boolean condition as its first argument. If this condition evaluates to
           false, an AssertionError is thrown, halting program execution. */

        // statusCode.runtimeType == int || statusCode.runtimeType == String,
        //Or
        statusCode is int || statusCode is String,
        'Status Code cannot be a ${statusCode.runtimeType}'
  );

  final String message;
  final dynamic statusCode;

  String get errorMessage => 'Error-Code: $statusCode; ${statusCode is String ? '' : 'Error:'} $message';

  @override
  List<dynamic> get props => [message, statusCode];
}


class CacheFailureRz extends FailureRz {

  CacheFailureRz({required super.message, required super.statusCode});
}


class ServerFailureRz extends FailureRz {
  ServerFailureRz({required super.message, required super.statusCode});

  ServerFailureRz.fromException(ServerExceptionRz exception)
      : this(message: exception.message, statusCode: exception.statusCode);
}