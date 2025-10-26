import 'package:medi_note/core/constants/attachment_type.dart';

class NoteAttachment {
  const NoteAttachment({
    required this.id,
    required this.noteId,
    required this.fileName,
    required this.filePath,
    required this.type,
    this.mimeType,
    this.fileSize,
    required this.createdAt,
  });

  final int id;
  final int noteId;
  final String fileName;
  final String filePath;
  final AttachmentType type;
  final String? mimeType;
  final int? fileSize;
  final DateTime createdAt;
}
