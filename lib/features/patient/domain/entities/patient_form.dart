import 'package:equatable/equatable.dart';

import 'package:medi_note/core/constants/patient_gender.dart';

class PatientForm extends Equatable {
  const PatientForm({
    required this.fullName,
    this.code,
    this.gender = PatientGender.unknown,
    this.dateOfBirth,
    this.phoneNumber,
    this.email,
    this.address,
    this.note,
  });

  final String fullName;
  final String? code;
  final PatientGender gender;
  final DateTime? dateOfBirth;
  final String? phoneNumber;
  final String? email;
  final String? address;
  final String? note;

  PatientForm copyWith({
    String? fullName,
    String? code,
    PatientGender? gender,
    DateTime? dateOfBirth,
    String? phoneNumber,
    String? email,
    String? address,
    String? note,
  }) {
    return PatientForm(
      fullName: fullName ?? this.fullName,
      code: code ?? this.code,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      address: address ?? this.address,
      note: note ?? this.note,
    );
  }

  @override
  List<Object?> get props => [
    fullName,
    code,
    gender,
    dateOfBirth,
    phoneNumber,
    email,
    address,
    note,
  ];
}
