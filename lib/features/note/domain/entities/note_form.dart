import 'package:medi_note/features/note/domain/entities/attachment_draft.dart';

class NoteForm {
  const NoteForm({
    required this.patientId,
    required this.content,
    this.taskId,
    this.title,
    this.attachments = const [],
  });

  final int patientId;
  final int? taskId;
  final String? title;
  final String content;
  final List<AttachmentDraft> attachments;
}
