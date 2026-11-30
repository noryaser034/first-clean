class ApiException implements Exception {
  const ApiException({required this.message, this.code});

  final String message;
  final String? code;
}
