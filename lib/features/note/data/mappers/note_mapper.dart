import 'package:medi_note/core/database/app_database.dart';
import 'package:medi_note/features/note/data/datasources/note_dao.dart';
import 'package:medi_note/features/note/domain/entities/note.dart';
import 'package:medi_note/features/note/domain/entities/note_attachment.dart';

extension NoteMapper on NoteWithAttachments {
  Note toDomain() {
    return Note(
      id: note.id,
      patientId: note.patientId,
      taskId: note.taskId,
      title: note.title,
      content: note.content,
      archived: note.archived,
      createdAt: note.createdAt,
      updatedAt: note.updatedAt,
      attachments: attachments
          .map((attachment) => attachment.toDomain())
          .toList(growable: false),
    );
  }
}

extension NoteAttachmentMapper on NoteAttachmentRow {
  NoteAttachment toDomain() {
    return NoteAttachment(
      id: id,
      noteId: noteId,
      fileName: fileName,
      filePath: filePath,
      type: type,
      mimeType: mimeType,
      fileSize: fileSize,
      createdAt: createdAt,
    );
  }
}
