import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/constants/attachment_type.dart';
import 'package:medi_note/core/database/app_database.dart';

part 'note_dao.g.dart';

class NoteWithAttachments {
  const NoteWithAttachments({required this.note, required this.attachments});

  final NoteRow note;
  final List<NoteAttachmentRow> attachments;
}

class NewNoteAttachment {
  const NewNoteAttachment({
    required this.fileName,
    required this.filePath,
    required this.type,
    this.mimeType,
    this.fileSize,
    required this.createdAt,
  });

  final String fileName;
  final String filePath;
  final AttachmentType type;
  final String? mimeType;
  final int? fileSize;
  final DateTime createdAt;
}

@lazySingleton
@DriftAccessor(tables: [PatientNotes, NoteAttachments])
class NoteDao extends DatabaseAccessor<AppDatabase> with _$NoteDaoMixin {
  NoteDao(super.db);

  Stream<List<NoteWithAttachments>> watchNotes({
    required int patientId,
    int? taskId,
  }) {
    final query = select(patientNotes)
      ..where((tbl) => tbl.patientId.equals(patientId))
      ..where((tbl) => tbl.archived.equals(false))
      ..orderBy([
        (tbl) =>
            OrderingTerm(expression: tbl.createdAt, mode: OrderingMode.desc),
      ]);

    if (taskId != null) {
      query.where((tbl) => tbl.taskId.equals(taskId));
    }

    return query.watch().asyncMap((notes) async {
      if (notes.isEmpty) {
        return const <NoteWithAttachments>[];
      }

      final noteIds = notes.map((note) => note.id).toList(growable: false);
      final attachmentsResult =
          await (select(noteAttachments)
                ..where((tbl) => tbl.noteId.isIn(noteIds))
                ..orderBy([
                  (tbl) => OrderingTerm(
                    expression: tbl.createdAt,
                    mode: OrderingMode.asc,
                  ),
                ]))
              .get();

      final groupedAttachments = <int, List<NoteAttachmentRow>>{};
      for (final attachment in attachmentsResult) {
        final list = groupedAttachments.putIfAbsent(
          attachment.noteId,
          () => <NoteAttachmentRow>[],
        );
        list.add(attachment);
      }

      return notes
          .map(
            (note) => NoteWithAttachments(
              note: note,
              attachments:
                  groupedAttachments[note.id] ?? const <NoteAttachmentRow>[],
            ),
          )
          .toList(growable: false);
    });
  }

  Future<int> insertNote(
    PatientNotesCompanion note,
    List<NewNoteAttachment> attachments,
  ) {
    return transaction(() async {
      final noteId = await into(patientNotes).insert(note);
      if (attachments.isNotEmpty) {
        await batch((batch) {
          batch.insertAll(
            noteAttachments,
            attachments
                .map(
                  (entry) => NoteAttachmentsCompanion.insert(
                    noteId: noteId,
                    fileName: entry.fileName,
                    filePath: entry.filePath,
                    mimeType: Value(entry.mimeType),
                    fileSize: Value(entry.fileSize),
                    type: entry.type,
                    createdAt: Value(entry.createdAt),
                  ),
                )
                .toList(growable: false),
            mode: InsertMode.insertOrAbort,
          );
        });
      }
      return noteId;
    });
  }

  Future<int> deleteNote(int id) {
    return (delete(patientNotes)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<List<NoteAttachmentRow>> getAttachmentsByNoteId(int noteId) {
    return (select(noteAttachments)
          ..where((tbl) => tbl.noteId.equals(noteId))
          ..orderBy([
            (tbl) =>
                OrderingTerm(expression: tbl.createdAt, mode: OrderingMode.asc),
          ]))
        .get();
  }
}
