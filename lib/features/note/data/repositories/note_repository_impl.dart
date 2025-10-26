import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:drift/drift.dart' show Value;
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/error/failures.dart';
import 'package:medi_note/core/database/app_database.dart';
import 'package:medi_note/core/storage/protected_storage.dart';
import 'package:medi_note/features/note/data/datasources/note_dao.dart';
import 'package:medi_note/features/note/data/mappers/note_mapper.dart';
import 'package:medi_note/features/note/domain/entities/note.dart';
import 'package:medi_note/features/note/domain/entities/note_form.dart';
import 'package:medi_note/features/note/domain/repositories/note_repository.dart';

@LazySingleton(as: NoteRepository)
class NoteRepositoryImpl implements NoteRepository {
  NoteRepositoryImpl(this._dao, this._protectedStorage);

  final NoteDao _dao;
  final ProtectedStorage _protectedStorage;

  @override
  Stream<Either<Failure, List<Note>>> watchNotes({
    required int patientId,
    int? taskId,
  }) {
    return _dao
        .watchNotes(patientId: patientId, taskId: taskId)
        .map((notes) => right(notes.map((item) => item.toDomain()).toList()));
  }

  @override
  Future<Either<Failure, int>> createNote(NoteForm form) async {
    try {
      final now = DateTime.now();
      final attachments = <NewNoteAttachment>[];

      for (final draft in form.attachments) {
        final storedPath = await _protectedStorage.saveFile(
          sourcePath: draft.sourcePath,
          fileName: draft.fileName,
        );
        attachments.add(
          NewNoteAttachment(
            fileName: draft.fileName,
            filePath: storedPath,
            type: draft.type,
            mimeType: draft.mimeType,
            fileSize: draft.fileSize,
            createdAt: now,
          ),
        );
      }

      final noteId = await _dao.insertNote(
        PatientNotesCompanion.insert(
          patientId: form.patientId,
          taskId: Value(form.taskId),
          title: Value(form.title),
          content: form.content,
          createdAt: Value(now),
          updatedAt: Value(now),
        ),
        attachments,
      );
      return right(noteId);
    } on ProtectedStorageException catch (error) {
      return left(StorageFailure(error.message));
    } on FileSystemException catch (error) {
      return left(StorageFailure(error.message));
    } catch (error) {
      return left(UnknownFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteNote(int id) async {
    try {
      final attachmentRows = await _dao.getAttachmentsByNoteId(id);
      await _dao.deleteNote(id);

      for (final attachment in attachmentRows) {
        final file = File(attachment.filePath);
        if (await file.exists()) {
          await file.delete();
        }
        await _protectedStorage.deleteFileIfManaged(attachment.filePath);
      }

      return right(null);
    } on ProtectedStorageException catch (error) {
      return left(StorageFailure(error.message));
    } on FileSystemException catch (error) {
      return left(StorageFailure(error.message));
    } catch (error) {
      return left(UnknownFailure(error.toString()));
    }
  }
}
