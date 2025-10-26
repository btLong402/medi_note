import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:medi_note/core/constants/attachment_type.dart';
import 'package:medi_note/core/constants/patient_gender.dart';
import 'package:medi_note/core/constants/task_repeat_interval.dart';
import 'package:medi_note/core/constants/task_status.dart';

part 'app_database.g.dart';

@DataClassName('PatientRow')
class Patients extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get code => text().withLength(min: 1, max: 32).nullable()();

  TextColumn get fullName => text().withLength(min: 1, max: 120)();

  TextColumn get gender => textEnum<PatientGender>().withDefault(
    Constant(PatientGender.unknown.name),
  )();

  DateTimeColumn get dateOfBirth => dateTime().nullable()();

  TextColumn get phoneNumber => text().nullable()();

  TextColumn get email => text().nullable()();

  TextColumn get address => text().nullable()();

  TextColumn get note => text().nullable()();

  BoolColumn get archived => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<String> get customConstraints => ['UNIQUE(code)'];
}

@DataClassName('TaskRow')
class PatientTasks extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get patientId => integer().references(Patients, #id)();

  TextColumn get title => text().withLength(min: 1, max: 200)();

  TextColumn get description => text().nullable()();

  TextColumn get status =>
      textEnum<TaskStatus>().withDefault(Constant(TaskStatus.pending.name))();

  DateTimeColumn get dueAt => dateTime().nullable()();

  DateTimeColumn get reminderAt => dateTime().nullable()();

  TextColumn get repeatInterval => textEnum<TaskRepeatInterval>().withDefault(
    Constant(TaskRepeatInterval.none.name),
  )();

  BoolColumn get archived => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'patient_tasks';
}

@DataClassName('NoteRow')
class PatientNotes extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get patientId => integer().references(Patients, #id)();

  IntColumn get taskId => integer().nullable().references(
    PatientTasks,
    #id,
    onDelete: KeyAction.setNull,
  )();

  TextColumn get title => text().nullable()();

  TextColumn get content => text().withLength(min: 1, max: 5000)();

  BoolColumn get archived => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'patient_notes';
}

@DataClassName('NoteAttachmentRow')
class NoteAttachments extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get noteId =>
      integer().references(PatientNotes, #id, onDelete: KeyAction.cascade)();

  TextColumn get fileName => text().withLength(min: 1, max: 255)();

  TextColumn get filePath => text().withLength(min: 1, max: 1024)();

  TextColumn get mimeType => text().nullable()();

  IntColumn get fileSize => integer().nullable()();

  TextColumn get type => textEnum<AttachmentType>()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  String get tableName => 'note_attachments';
}

@LazySingleton()
@DriftDatabase(tables: [Patients, PatientTasks, PatientNotes, NoteAttachments])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  static QueryExecutor _openConnection() {
    return LazyDatabase(() async {
      final directory = await getApplicationDocumentsDirectory();
      final file = File(p.join(directory.path, 'medi_note.db'));
      return NativeDatabase.createInBackground(file);
    });
  }

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async => m.createAll(),
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.createTable(patientTasks);
      }
      if (from < 3) {
        await customStatement(
          "ALTER TABLE patient_tasks ADD COLUMN repeat_interval TEXT NOT NULL DEFAULT '${TaskRepeatInterval.none.name}'",
        );
      }
      if (from < 4) {
        await m.createTable(patientNotes);
        await m.createTable(noteAttachments);
      }
    },
  );
}
