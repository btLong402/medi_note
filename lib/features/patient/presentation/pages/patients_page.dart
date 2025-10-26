import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:medi_note/core/constants/patient_gender.dart';
import 'package:medi_note/core/di/injection_container.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/patient/domain/entities/patient_form.dart';
import 'package:medi_note/features/patient/presentation/cubit/patient_list_cubit.dart';
import 'package:medi_note/shared/widgets/app_bar/app_bar_custom.dart';

class PatientsPage extends StatelessWidget {
  const PatientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PatientListCubit>()..watchPatients(),
      child: const _PatientsView(),
    );
  }
}

class _PatientsView extends StatefulWidget {
  const _PatientsView();

  @override
  State<_PatientsView> createState() => _PatientsViewState();
}

class _PatientsViewState extends State<_PatientsView> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<PatientListCubit, PatientListState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.lastCreatedPatientId != current.lastCreatedPatientId,
      listener: (context, state) {
        if (state.hasError) {
          _showSnack(context, state.errorMessage ?? 'Unexpected error');
          context.read<PatientListCubit>().clearFeedback();
        } else if (state.lastCreatedPatientId != null) {
          _showSnack(context, 'Patient saved');
          context.read<PatientListCubit>().clearFeedback();
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: AppBarCustom(title: 'Patients'),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _openCreatePatientSheet,
          icon: const Icon(Icons.person_add_alt_1_rounded),
          label: const Text('Add Patient'),
        ),
        body: BlocBuilder<PatientListCubit, PatientListState>(
          builder: (context, state) {
            final theme = Theme.of(context);

            if (state.isLoading && state.patients.isEmpty) {
              return const SafeArea(
                child: Center(child: CircularProgressIndicator()),
              );
            }

            return SafeArea(
              child: DecoratedBox(
                // UI improved: gradient canvas brings depth to the list area.
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.surfaceVariant.withValues(alpha: 0.24),
                      theme.colorScheme.surface,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: state.patients.isEmpty
                      ? const _EmptyPatientsView()
                      : _PatientsList(
                          patients: state.patients,
                          isLoading: state.isLoading,
                          onRefresh: () async {
                            context.read<PatientListCubit>().watchPatients();
                          },
                          onAddPatient: _openCreatePatientSheet,
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _openCreatePatientSheet() async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: context.read<PatientListCubit>(),
        child: const _PatientFormSheet(),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      _showSnack(context, 'Patient created successfully');
    }
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _EmptyPatientsView extends StatelessWidget {
  const _EmptyPatientsView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 64,
                  width: 64,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(
                    Icons.people_outline,
                    color: theme.colorScheme.primary,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'No patients yet',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'Add your first patient to start tracking tasks, reminders, and notes seamlessly.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PatientsList extends StatelessWidget {
  const _PatientsList({
    required this.patients,
    required this.isLoading,
    required this.onRefresh,
    required this.onAddPatient,
  });

  final List<PatientEntity> patients;
  final bool isLoading;
  final Future<void> Function() onRefresh;
  final VoidCallback onAddPatient;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 120),
        itemCount: patients.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _PatientsHeader(
                  count: patients.length,
                  isLoading: isLoading,
                  onAddPatient: onAddPatient,
                ),
                const SizedBox(height: 16),
              ],
            );
          }

          final patient = patients[index - 1];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _PatientCard(patient: patient),
          );
        },
      ),
    );
  }
}

class _PatientsHeader extends StatelessWidget {
  const _PatientsHeader({
    required this.count,
    required this.isLoading,
    required this.onAddPatient,
  });

  final int count;
  final bool isLoading;
  final VoidCallback onAddPatient;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradientEnd = Color.lerp(
      theme.colorScheme.primary,
      theme.colorScheme.tertiary,
      0.3,
    )!;
    final onPrimary = theme.colorScheme.onPrimary;

    return AnimatedOpacity(
      // UI improved: hero header for patient overview.
      duration: const Duration(milliseconds: 300),
      opacity: isLoading ? 0.75 : 1,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.colorScheme.primary, gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.primary.withValues(alpha: 0.22),
              blurRadius: 32,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Patient directory',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.people_outline,
                    color: onPrimary.withValues(alpha: 0.8),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Total patients',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: onPrimary.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$count',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: onPrimary,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Keep your care team connected by maintaining up-to-date patient profiles.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: onPrimary.withValues(alpha: 0.85),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onAddPatient,
                style: FilledButton.styleFrom(
                  backgroundColor: onPrimary,
                  foregroundColor: theme.colorScheme.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  textStyle: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: const Text('Add patient'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PatientCard extends StatelessWidget {
  const _PatientCard({required this.patient});

  final PatientEntity patient;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtitleParts = <String>[
      if (patient.code?.isNotEmpty == true) 'ID ${patient.code}',
      if (patient.phoneNumber?.isNotEmpty == true) patient.phoneNumber!,
      if (patient.email?.isNotEmpty == true) patient.email!,
    ];
    final visuals = _GenderVisuals.resolve(theme, patient.gender);
    final tappable = patient.id != null;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: tappable
            ? () => context.pushNamed(
                'patientTasks',
                pathParameters: {'patientId': patient.id!.toString()},
                extra: patient,
              )
            : null,
        borderRadius: BorderRadius.circular(28),
        child: Ink(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.08),
            ),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.shadow.withValues(alpha: 0.04),
                blurRadius: 26,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 58,
                      width: 58,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            visuals.accent.withValues(alpha: 0.28),
                            visuals.accent.withValues(alpha: 0.12),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _initialsOf(patient.fullName),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  patient.fullName,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.error.withValues(
                                    alpha: 0.08,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: IconButton(
                                  onPressed: () =>
                                      _confirmDelete(context, patient),
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: theme.colorScheme.error,
                                  ),
                                  tooltip: 'Delete patient',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              for (final detail in subtitleParts)
                                _InfoChip(label: detail),
                              if (patient.address?.isNotEmpty == true)
                                _InfoChip(label: patient.address!),
                            ],
                          ),
                          if (patient.note?.isNotEmpty == true) ...[
                            const SizedBox(height: 12),
                            Text(
                              patient.note!,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: visuals.accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(visuals.icon, size: 18, color: visuals.accent),
                          const SizedBox(width: 6),
                          Text(
                            visuals.label,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: visuals.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.chevron_right,
                      color: theme.colorScheme.outline.withValues(alpha: 0.6),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    PatientEntity patient,
  ) async {
    final cubit = context.read<PatientListCubit>();
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete patient'),
        content: Text('Are you sure you want to delete ${patient.fullName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (result == true) {
      final success = await cubit.deletePatient(patient.id!);
      if (success && context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text('${patient.fullName} deleted')),
          );
      }
    }
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _GenderVisuals {
  const _GenderVisuals({
    required this.label,
    required this.accent,
    required this.icon,
  });

  final String label;
  final Color accent;
  final IconData icon;

  static _GenderVisuals resolve(ThemeData theme, PatientGender gender) {
    switch (gender) {
      case PatientGender.male:
        return _GenderVisuals(
          label: 'Male',
          accent: theme.colorScheme.primary,
          icon: Icons.male_rounded,
        );
      case PatientGender.female:
        return _GenderVisuals(
          label: 'Female',
          accent: theme.colorScheme.secondary,
          icon: Icons.female_rounded,
        );
      case PatientGender.other:
        return _GenderVisuals(
          label: 'Other',
          accent: theme.colorScheme.tertiary,
          icon: Icons.transgender_rounded,
        );
      case PatientGender.unknown:
        return _GenderVisuals(
          label: 'Not specified',
          accent: theme.colorScheme.outline,
          icon: Icons.help_outline_rounded,
        );
    }
  }
}

String _initialsOf(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) {
    return '--';
  }
  final parts = trimmed
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .toList();
  if (parts.isEmpty) {
    return '--';
  }
  final first = parts.first[0].toUpperCase();
  if (parts.length == 1) {
    return first;
  }
  final last = parts.last[0].toUpperCase();
  return '$first$last';
}

class _PatientFormSheet extends StatefulWidget {
  const _PatientFormSheet();

  @override
  State<_PatientFormSheet> createState() => _PatientFormSheetState();
}

class _PatientFormSheetState extends State<_PatientFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _codeController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _noteController = TextEditingController();
  PatientGender _gender = PatientGender.unknown;
  DateTime? _dateOfBirth;

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.of(context).viewInsets;
    final cubit = context.watch<PatientListCubit>();
    final state = cubit.state;

    return Padding(
      padding: EdgeInsets.only(bottom: insets.bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'New Patient',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    IconButton(
                      onPressed: state.isActionInProgress
                          ? null
                          : () => Navigator.of(context).pop(false),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Full name',
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Name is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _codeController,
                  decoration: const InputDecoration(
                    labelText: 'Patient ID (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<PatientGender>(
                  initialValue: _gender,
                  decoration: const InputDecoration(
                    labelText: 'Gender',
                    border: OutlineInputBorder(),
                  ),
                  items: PatientGender.values
                      .map(
                        (gender) => DropdownMenuItem(
                          value: gender,
                          child: Text(_genderLabel(gender)),
                        ),
                      )
                      .toList(),
                  onChanged: state.isActionInProgress
                      ? null
                      : (value) {
                          if (value != null) {
                            setState(() => _gender = value);
                          }
                        },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _phoneController,
                        decoration: const InputDecoration(
                          labelText: 'Phone',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.phone,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Address',
                    border: OutlineInputBorder(),
                  ),
                  minLines: 1,
                  maxLines: 2,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _noteController,
                  decoration: const InputDecoration(
                    labelText: 'Notes',
                    border: OutlineInputBorder(),
                  ),
                  minLines: 2,
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: state.isActionInProgress ? null : _pickDate,
                        icon: const Icon(Icons.cake_outlined),
                        label: Text(
                          _dateOfBirth == null
                              ? 'Date of birth'
                              : _dateOfBirth!
                                    .toLocal()
                                    .toIso8601String()
                                    .split('T')
                                    .first,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: state.isActionInProgress ? null : _submit,
                        child: state.isActionInProgress
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('Save'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (state.hasError)
                  Text(
                    state.errorMessage ?? 'Could not save patient',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateOfBirth ?? DateTime(now.year - 20),
      firstDate: DateTime(now.year - 120),
      lastDate: now,
    );
    if (picked != null) {
      setState(() => _dateOfBirth = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final cubit = context.read<PatientListCubit>();
    final form = PatientForm(
      fullName: _nameController.text.trim(),
      code: _codeController.text.trim().isEmpty
          ? null
          : _codeController.text.trim(),
      gender: _gender,
      dateOfBirth: _dateOfBirth,
      phoneNumber: _phoneController.text.trim().isEmpty
          ? null
          : _phoneController.text.trim(),
      email: _emailController.text.trim().isEmpty
          ? null
          : _emailController.text.trim(),
      address: _addressController.text.trim().isEmpty
          ? null
          : _addressController.text.trim(),
      note: _noteController.text.trim().isEmpty
          ? null
          : _noteController.text.trim(),
    );

    final success = await cubit.addPatient(form);
    if (!mounted) return;

    if (success) {
      Navigator.of(context).pop(true);
    }
  }

  String _genderLabel(PatientGender gender) {
    switch (gender) {
      case PatientGender.male:
        return 'Male';
      case PatientGender.female:
        return 'Female';
      case PatientGender.other:
        return 'Other';
      case PatientGender.unknown:
        return 'Prefer not to say';
    }
  }
}
