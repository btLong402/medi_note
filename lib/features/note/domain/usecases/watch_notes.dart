import 'package:injectable/injectable.dart';

import 'package:medi_note/core/usecase/usecase.dart';
import 'package:medi_note/features/note/domain/entities/note.dart';
import 'package:medi_note/features/note/domain/repositories/note_repository.dart';

class WatchNotesParams {
  const WatchNotesParams({required this.patientId, this.taskId});

  final int patientId;
  final int? taskId;
}

@lazySingleton
class WatchNotesUseCase extends StreamUseCase<List<Note>, WatchNotesParams> {
  WatchNotesUseCase(this._repository);

  final NoteRepository _repository;

  @override
  StreamResult<List<Note>> call(WatchNotesParams params) {
    return _repository.watchNotes(
      patientId: params.patientId,
      taskId: params.taskId,
    );
  }
}
