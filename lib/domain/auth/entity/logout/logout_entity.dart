class LogoutEntity {
  final List<dynamic> data;
  final String message;
  final List<dynamic> error;
  final int status;

  const LogoutEntity({
    required this.data,
    required this.message,
    required this.error,
    required this.status,
  });
}