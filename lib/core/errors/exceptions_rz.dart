import 'package:equatable/equatable.dart';

class ServerExceptionRz extends Equatable implements Exception {
  const
  ServerExceptionRz({required this.message, required this.statusCode});

  final String message;
  final String statusCode;

  @override
  List<dynamic> get props => [message, statusCode];

}

class CacheExceptionRz extends Equatable implements Exception {

  const CacheExceptionRz({required this.message, this.statusCode = 500});

  final String message;
  final int statusCode;
  @override
  List<dynamic> get props => [message, statusCode];

}