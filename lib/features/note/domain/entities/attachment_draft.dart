import 'package:medi_note/core/constants/attachment_type.dart';

class AttachmentDraft {
  const AttachmentDraft({
    required this.sourcePath,
    required this.fileName,
    required this.type,
    this.mimeType,
    this.fileSize,
  });

  final String sourcePath;
  final String fileName;
  final AttachmentType type;
  final String? mimeType;
  final int? fileSize;
}
