import 'package:medi_note/features/note/domain/entities/note_attachment.dart';

class Note {
  const Note({
    required this.id,
    required this.patientId,
    this.taskId,
    this.title,
    required this.content,
    required this.archived,
    required this.createdAt,
    required this.updatedAt,
    required this.attachments,
  });

  final int id;
  final int patientId;
  final int? taskId;
  final String? title;
  final String content;
  final bool archived;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<NoteAttachment> attachments;

  Note copyWith({
    int? id,
    int? patientId,
    int? taskId,
    String? title,
    String? content,
    bool? archived,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<NoteAttachment>? attachments,
  }) {
    return Note(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      taskId: taskId ?? this.taskId,
      title: title ?? this.title,
      content: content ?? this.content,
      archived: archived ?? this.archived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      attachments: attachments ?? this.attachments,
    );
  }
}
