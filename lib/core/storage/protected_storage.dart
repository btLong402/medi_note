abstract class ProtectedStorage {
  Future<String> saveFile({
    required String sourcePath,
    required String fileName,
  });

  Future<void> deleteFileIfManaged(String path);
}

class ProtectedStorageException implements Exception {
  ProtectedStorageException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => 'ProtectedStorageException: $message';
}
