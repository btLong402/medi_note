import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:medi_note/core/storage/protected_storage.dart';

@LazySingleton(as: ProtectedStorage)
class ProtectedStorageImpl implements ProtectedStorage {
  ProtectedStorageImpl();

  Directory? _cachedDirectory;

  @override
  Future<String> saveFile({
    required String sourcePath,
    required String fileName,
  }) async {
    try {
      final targetDirectory = await _ensureDirectory();
      final sanitizedName = _sanitizeFileName(fileName);
      final destination = File(p.join(targetDirectory.path, sanitizedName));
      await destination.parent.create(recursive: true);

      final sourceFile = File(sourcePath);
      if (!await sourceFile.exists()) {
        throw ProtectedStorageException(
          'Source file does not exist',
          cause: sourcePath,
        );
      }

      final copied = await sourceFile.copy(destination.path);
      return copied.path;
    } on ProtectedStorageException {
      rethrow;
    } catch (error) {
      throw ProtectedStorageException(
        'Failed to persist attachment',
        cause: error,
      );
    }
  }

  @override
  Future<void> deleteFileIfManaged(String path) async {
    try {
      final targetDirectory = await _ensureDirectory();
      if (!p.isWithin(targetDirectory.path, path)) {
        return;
      }

      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (error) {
      throw ProtectedStorageException(
        'Failed to delete attachment',
        cause: error,
      );
    }
  }

  Future<Directory> _ensureDirectory() async {
    if (_cachedDirectory != null) {
      return _cachedDirectory!;
    }

    final root = await getApplicationSupportDirectory();
    final protected = Directory(p.join(root.path, 'attachments'));
    if (!await protected.exists()) {
      await protected.create(recursive: true);
    }
    _cachedDirectory = protected;
    return protected;
  }

  String _sanitizeFileName(String name) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final clean = name.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
    final extension = p.extension(clean);
    final base = p.basenameWithoutExtension(clean);
    final safeBase = base.isEmpty ? 'attachment' : base;
    return '${safeBase}_$timestamp$extension';
  }
}
