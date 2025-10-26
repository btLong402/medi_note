import 'package:dartz/dartz.dart';

import 'package:medi_note/core/error/failures.dart';
import 'package:medi_note/features/note/domain/entities/note.dart';
import 'package:medi_note/features/note/domain/entities/note_form.dart';

abstract class NoteRepository {
  Stream<Either<Failure, List<Note>>> watchNotes({
    required int patientId,
    int? taskId,
  });

  Future<Either<Failure, int>> createNote(NoteForm form);

  Future<Either<Failure, void>> deleteNote(int id);
}
