import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/error/failures.dart';
import 'package:medi_note/features/dashboard/data/datasources/dashboard_dao.dart';
import 'package:medi_note/features/dashboard/data/mappers/dashboard_mapper.dart';
import 'package:medi_note/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:medi_note/features/dashboard/domain/repositories/dashboard_repository.dart';

@LazySingleton(as: DashboardRepository)
class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl(this._dao);

  final DashboardDao _dao;

  @override
  Stream<Either<Failure, DashboardSummary>> watchSummary() async* {
    try {
      await for (final data in _dao.watchSummary()) {
        yield right(data.toDomain());
      }
    } catch (error) {
      yield left(UnknownFailure(error.toString()));
    }
  }
}
