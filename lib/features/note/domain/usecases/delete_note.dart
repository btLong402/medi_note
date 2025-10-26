import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/note/domain/repositories/note_repository.dart';

@lazySingleton
class DeleteNoteUseCase extends UseCase<void, int> {
  DeleteNoteUseCase(this._repository);

  final NoteRepository _repository;

  @override
  FutureResult<void> call(int params) {
    return _repository.deleteNote(params);
  }
}
