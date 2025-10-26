import 'package:equatable/equatable.dart';

import 'package:medi_note/core/constants/patient_gender.dart';

class PatientEntity extends Equatable {
  const PatientEntity({
    this.id,
    this.code,
    required this.fullName,
    this.gender = PatientGender.unknown,
    this.dateOfBirth,
    this.phoneNumber,
    this.email,
    this.address,
    this.note,
    this.archived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final String? code;
  final String fullName;
  final PatientGender gender;
  final DateTime? dateOfBirth;
  final String? phoneNumber;
  final String? email;
  final String? address;
  final String? note;
  final bool archived;
  final DateTime createdAt;
  final DateTime updatedAt;

  PatientEntity copyWith({
    int? id,
    String? code,
    String? fullName,
    PatientGender? gender,
    DateTime? dateOfBirth,
    String? phoneNumber,
    String? email,
    String? address,
    String? note,
    bool? archived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PatientEntity(
      id: id ?? this.id,
      code: code ?? this.code,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      address: address ?? this.address,
      note: note ?? this.note,
      archived: archived ?? this.archived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    code,
    fullName,
    gender,
    dateOfBirth,
    phoneNumber,
    email,
    address,
    note,
    archived,
    createdAt,
    updatedAt,
  ];
}
