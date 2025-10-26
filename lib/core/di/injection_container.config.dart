// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    as _i163;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:local_auth/local_auth.dart' as _i152;
import 'package:medi_note/core/database/app_database.dart' as _i662;
import 'package:medi_note/core/di/core_module.dart' as _i923;
import 'package:medi_note/core/di/notification_module.dart' as _i1056;
import 'package:medi_note/core/network/dio_client_module.dart' as _i838;
import 'package:medi_note/core/router/app_router.dart' as _i236;
import 'package:medi_note/core/services/biometric_auth_service.dart' as _i713;
import 'package:medi_note/core/services/reminder_scheduler.dart' as _i310;
import 'package:medi_note/core/storage/protected_storage.dart' as _i103;
import 'package:medi_note/core/storage/protected_storage_impl.dart' as _i531;
import 'package:medi_note/features/auth/data/data_source/auth_local_data_source.dart'
    as _i652;
import 'package:medi_note/features/auth/data/repository/auth_repository_impl.dart'
    as _i769;
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart'
    as _i360;
import 'package:medi_note/features/auth/domain/usecases/authenticate_biometric_usecase.dart'
    as _i246;
import 'package:medi_note/features/auth/domain/usecases/clear_pin_usecase.dart'
    as _i998;
import 'package:medi_note/features/auth/domain/usecases/get_biometric_enabled_usecase.dart'
    as _i641;
import 'package:medi_note/features/auth/domain/usecases/get_pin_status_usecase.dart'
    as _i370;
import 'package:medi_note/features/auth/domain/usecases/has_enrolled_biometrics_usecase.dart'
    as _i1045;
import 'package:medi_note/features/auth/domain/usecases/save_pin_usecase.dart'
    as _i276;
import 'package:medi_note/features/auth/domain/usecases/set_biometric_enabled_usecase.dart'
    as _i1062;
import 'package:medi_note/features/auth/domain/usecases/verify_pin_usecase.dart'
    as _i571;
import 'package:medi_note/features/auth/presentation/cubit/auth_cubit.dart'
    as _i371;
import 'package:medi_note/features/dashboard/data/datasources/dashboard_dao.dart'
    as _i337;
import 'package:medi_note/features/dashboard/data/repositories/dashboard_repository_impl.dart'
    as _i354;
import 'package:medi_note/features/dashboard/domain/repositories/dashboard_repository.dart'
    as _i834;
import 'package:medi_note/features/dashboard/domain/usecases/watch_dashboard_summary_usecase.dart'
    as _i332;
import 'package:medi_note/features/dashboard/presentation/cubit/dashboard_cubit.dart'
    as _i156;
import 'package:medi_note/features/note/data/datasources/note_dao.dart'
    as _i111;
import 'package:medi_note/features/note/data/repositories/note_repository_impl.dart'
    as _i636;
import 'package:medi_note/features/note/domain/repositories/note_repository.dart'
    as _i1044;
import 'package:medi_note/features/note/domain/usecases/create_note.dart'
    as _i245;
import 'package:medi_note/features/note/domain/usecases/delete_note.dart'
    as _i1055;
import 'package:medi_note/features/note/domain/usecases/watch_notes.dart'
    as _i637;
import 'package:medi_note/features/patient/data/datasources/patient_dao.dart'
    as _i800;
import 'package:medi_note/features/patient/data/repositories/patient_repository_impl.dart'
    as _i1067;
import 'package:medi_note/features/patient/domain/repositories/patient_repository.dart'
    as _i621;
import 'package:medi_note/features/patient/domain/usecases/archive_patient_usecase.dart'
    as _i525;
import 'package:medi_note/features/patient/domain/usecases/create_patient_usecase.dart'
    as _i86;
import 'package:medi_note/features/patient/domain/usecases/delete_patient_usecase.dart'
    as _i145;
import 'package:medi_note/features/patient/domain/usecases/get_patient_usecase.dart'
    as _i638;
import 'package:medi_note/features/patient/domain/usecases/update_patient_usecase.dart'
    as _i828;
import 'package:medi_note/features/patient/domain/usecases/watch_patients_usecase.dart'
    as _i389;
import 'package:medi_note/features/patient/presentation/cubit/patient_list_cubit.dart'
    as _i685;
import 'package:medi_note/features/task/data/datasources/task_dao.dart'
    as _i253;
import 'package:medi_note/features/task/data/repositories/task_repository_impl.dart'
    as _i562;
import 'package:medi_note/features/task/domain/repositories/task_repository.dart'
    as _i905;
import 'package:medi_note/features/task/domain/usecases/create_task_usecase.dart'
    as _i920;
import 'package:medi_note/features/task/domain/usecases/delete_task_usecase.dart'
    as _i751;
import 'package:medi_note/features/task/domain/usecases/get_task_usecase.dart'
    as _i865;
import 'package:medi_note/features/task/domain/usecases/update_task_status_usecase.dart'
    as _i229;
import 'package:medi_note/features/task/domain/usecases/update_task_usecase.dart'
    as _i655;
import 'package:medi_note/features/task/domain/usecases/watch_tasks_by_patient_usecase.dart'
    as _i228;
import 'package:medi_note/features/task/presentation/cubit/task_list_cubit.dart'
    as _i411;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    final notificationModule = _$NotificationModule();
    final dioClientModule = _$DioClientModule();
    gh.lazySingleton<_i662.AppDatabase>(() => _i662.AppDatabase());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => coreModule.secureStorage,
    );
    gh.lazySingleton<_i152.LocalAuthentication>(() => coreModule.localAuth);
    gh.lazySingleton<_i163.FlutterLocalNotificationsPlugin>(
      () => notificationModule.flutterLocalNotificationsPlugin,
    );
    gh.lazySingletonAsync<_i361.Dio>(() => dioClientModule.dio());
    gh.lazySingleton<_i236.AppRouter>(() => _i236.AppRouter());
    gh.lazySingleton<_i713.BiometricAuthService>(
      () => _i713.BiometricAuthService(gh<_i152.LocalAuthentication>()),
    );
    gh.lazySingleton<_i103.ProtectedStorage>(
      () => _i531.ProtectedStorageImpl(),
    );
    gh.lazySingleton<_i652.AuthLocalDataSource>(
      () => _i652.AuthLocalDataSourceImpl(
        secureStorage: gh<_i558.FlutterSecureStorage>(),
        localAuth: gh<_i152.LocalAuthentication>(),
      ),
    );
    gh.lazySingleton<_i337.DashboardDao>(
      () => _i337.DashboardDao(gh<_i662.AppDatabase>()),
    );
    gh.lazySingleton<_i111.NoteDao>(
      () => _i111.NoteDao(gh<_i662.AppDatabase>()),
    );
    gh.lazySingleton<_i800.PatientDao>(
      () => _i800.PatientDao(gh<_i662.AppDatabase>()),
    );
    gh.lazySingleton<_i253.TaskDao>(
      () => _i253.TaskDao(gh<_i662.AppDatabase>()),
    );
    gh.lazySingleton<_i621.PatientRepository>(
      () => _i1067.PatientRepositoryImpl(gh<_i800.PatientDao>()),
    );
    gh.lazySingleton<_i360.AuthRepository>(
      () => _i769.AuthRepositoryImpl(gh<_i652.AuthLocalDataSource>()),
    );
    gh.lazySingleton<_i310.ReminderScheduler>(
      () =>
          _i310.ReminderScheduler(gh<_i163.FlutterLocalNotificationsPlugin>()),
    );
    gh.lazySingleton<_i834.DashboardRepository>(
      () => _i354.DashboardRepositoryImpl(gh<_i337.DashboardDao>()),
    );
    gh.lazySingleton<_i905.TaskRepository>(
      () => _i562.TaskRepositoryImpl(gh<_i253.TaskDao>()),
    );
    gh.lazySingleton<_i525.ArchivePatientUseCase>(
      () => _i525.ArchivePatientUseCase(gh<_i621.PatientRepository>()),
    );
    gh.lazySingleton<_i86.CreatePatientUseCase>(
      () => _i86.CreatePatientUseCase(gh<_i621.PatientRepository>()),
    );
    gh.lazySingleton<_i145.DeletePatientUseCase>(
      () => _i145.DeletePatientUseCase(gh<_i621.PatientRepository>()),
    );
    gh.lazySingleton<_i638.GetPatientUseCase>(
      () => _i638.GetPatientUseCase(gh<_i621.PatientRepository>()),
    );
    gh.lazySingleton<_i828.UpdatePatientUseCase>(
      () => _i828.UpdatePatientUseCase(gh<_i621.PatientRepository>()),
    );
    gh.lazySingleton<_i389.WatchPatientsUseCase>(
      () => _i389.WatchPatientsUseCase(gh<_i621.PatientRepository>()),
    );
    gh.factory<_i685.PatientListCubit>(
      () => _i685.PatientListCubit(
        gh<_i389.WatchPatientsUseCase>(),
        gh<_i86.CreatePatientUseCase>(),
        gh<_i828.UpdatePatientUseCase>(),
        gh<_i525.ArchivePatientUseCase>(),
        gh<_i145.DeletePatientUseCase>(),
      ),
    );
    gh.lazySingleton<_i1044.NoteRepository>(
      () => _i636.NoteRepositoryImpl(
        gh<_i111.NoteDao>(),
        gh<_i103.ProtectedStorage>(),
      ),
    );
    gh.lazySingleton<_i332.WatchDashboardSummaryUseCase>(
      () => _i332.WatchDashboardSummaryUseCase(gh<_i834.DashboardRepository>()),
    );
    gh.lazySingleton<_i920.CreateTaskUseCase>(
      () => _i920.CreateTaskUseCase(gh<_i905.TaskRepository>()),
    );
    gh.lazySingleton<_i751.DeleteTaskUseCase>(
      () => _i751.DeleteTaskUseCase(gh<_i905.TaskRepository>()),
    );
    gh.lazySingleton<_i865.GetTaskUseCase>(
      () => _i865.GetTaskUseCase(gh<_i905.TaskRepository>()),
    );
    gh.lazySingleton<_i229.UpdateTaskStatusUseCase>(
      () => _i229.UpdateTaskStatusUseCase(gh<_i905.TaskRepository>()),
    );
    gh.lazySingleton<_i655.UpdateTaskUseCase>(
      () => _i655.UpdateTaskUseCase(gh<_i905.TaskRepository>()),
    );
    gh.lazySingleton<_i228.WatchTasksByPatientUseCase>(
      () => _i228.WatchTasksByPatientUseCase(gh<_i905.TaskRepository>()),
    );
    gh.lazySingleton<_i246.AuthenticateBiometricUseCase>(
      () => _i246.AuthenticateBiometricUseCase(gh<_i360.AuthRepository>()),
    );
    gh.lazySingleton<_i998.ClearPinUseCase>(
      () => _i998.ClearPinUseCase(gh<_i360.AuthRepository>()),
    );
    gh.lazySingleton<_i641.GetBiometricEnabledUseCase>(
      () => _i641.GetBiometricEnabledUseCase(gh<_i360.AuthRepository>()),
    );
    gh.lazySingleton<_i370.GetPinStatusUseCase>(
      () => _i370.GetPinStatusUseCase(gh<_i360.AuthRepository>()),
    );
    gh.lazySingleton<_i1045.HasEnrolledBiometricsUseCase>(
      () => _i1045.HasEnrolledBiometricsUseCase(gh<_i360.AuthRepository>()),
    );
    gh.lazySingleton<_i276.SavePinUseCase>(
      () => _i276.SavePinUseCase(gh<_i360.AuthRepository>()),
    );
    gh.lazySingleton<_i1062.SetBiometricEnabledUseCase>(
      () => _i1062.SetBiometricEnabledUseCase(gh<_i360.AuthRepository>()),
    );
    gh.lazySingleton<_i571.VerifyPinUseCase>(
      () => _i571.VerifyPinUseCase(gh<_i360.AuthRepository>()),
    );
    gh.factory<_i411.TaskListCubit>(
      () => _i411.TaskListCubit(
        gh<_i228.WatchTasksByPatientUseCase>(),
        gh<_i920.CreateTaskUseCase>(),
        gh<_i655.UpdateTaskUseCase>(),
        gh<_i229.UpdateTaskStatusUseCase>(),
        gh<_i751.DeleteTaskUseCase>(),
        gh<_i310.ReminderScheduler>(),
      ),
    );
    gh.lazySingleton<_i245.CreateNoteUseCase>(
      () => _i245.CreateNoteUseCase(gh<_i1044.NoteRepository>()),
    );
    gh.lazySingleton<_i1055.DeleteNoteUseCase>(
      () => _i1055.DeleteNoteUseCase(gh<_i1044.NoteRepository>()),
    );
    gh.lazySingleton<_i637.WatchNotesUseCase>(
      () => _i637.WatchNotesUseCase(gh<_i1044.NoteRepository>()),
    );
    gh.factory<_i156.DashboardCubit>(
      () => _i156.DashboardCubit(gh<_i332.WatchDashboardSummaryUseCase>()),
    );
    gh.factory<_i371.AuthCubit>(
      () => _i371.AuthCubit(
        gh<_i370.GetPinStatusUseCase>(),
        gh<_i571.VerifyPinUseCase>(),
        gh<_i276.SavePinUseCase>(),
        gh<_i998.ClearPinUseCase>(),
        gh<_i246.AuthenticateBiometricUseCase>(),
        gh<_i641.GetBiometricEnabledUseCase>(),
        gh<_i1062.SetBiometricEnabledUseCase>(),
        gh<_i1045.HasEnrolledBiometricsUseCase>(),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i923.CoreModule {}

class _$NotificationModule extends _i1056.NotificationModule {}

class _$DioClientModule extends _i838.DioClientModule {}
