import 'package:drift/drift.dart';

import 'package:medi_note/core/database/app_database.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/patient/domain/entities/patient_form.dart';

extension PatientRowMapper on PatientRow {
  PatientEntity toEntity() {
    return PatientEntity(
      id: id,
      code: code,
      fullName: fullName,
      gender: gender,
      dateOfBirth: dateOfBirth,
      phoneNumber: phoneNumber,
      email: email,
      address: address,
      note: note,
      archived: archived,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

PatientsCompanion patientFormToCompanion(PatientForm form) {
  final now = DateTime.now();
  return PatientsCompanion.insert(
    code: Value(form.code),
    fullName: form.fullName,
    gender: Value(form.gender),
    dateOfBirth: Value(form.dateOfBirth),
    phoneNumber: Value(form.phoneNumber),
    email: Value(form.email),
    address: Value(form.address),
    note: Value(form.note),
    createdAt: Value(now),
    updatedAt: Value(now),
  );
}

PatientsCompanion patientEntityToCompanion(PatientEntity patient) {
  if (patient.id == null) {
    throw ArgumentError('Patient id must be provided for update operations');
  }
  return PatientsCompanion(
    id: Value(patient.id!),
    code: Value(patient.code),
    fullName: Value(patient.fullName),
    gender: Value(patient.gender),
    dateOfBirth: Value(patient.dateOfBirth),
    phoneNumber: Value(patient.phoneNumber),
    email: Value(patient.email),
    address: Value(patient.address),
    note: Value(patient.note),
    archived: Value(patient.archived),
    createdAt: Value(patient.createdAt),
    updatedAt: Value(DateTime.now()),
  );
}
