import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/note/domain/entities/note_form.dart';
import 'package:medi_note/features/note/domain/repositories/note_repository.dart';

@lazySingleton
class CreateNoteUseCase extends UseCase<int, NoteForm> {
  CreateNoteUseCase(this._repository);

  final NoteRepository _repository;

  @override
  FutureResult<int> call(NoteForm params) {
    return _repository.createNote(params);
  }
}
