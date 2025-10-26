import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:medi_note/core/constants/task_repeat_interval.dart';
import 'package:medi_note/core/constants/task_status.dart';
import 'package:medi_note/core/di/injection_container.dart';
import 'package:medi_note/features/patient/domain/entities/patient.dart';
import 'package:medi_note/features/task/domain/entities/task.dart';
import 'package:medi_note/features/task/domain/entities/task_form.dart';
import 'package:medi_note/features/task/presentation/cubit/task_list_cubit.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({super.key, required this.patient});

  final PatientEntity patient;

  @override
  Widget build(BuildContext context) {
    final patientId = patient.id;
    if (patientId == null) {
      return const Scaffold(body: Center(child: Text('Patient not found')));
    }

    return BlocProvider(
      create: (_) => getIt<TaskListCubit>()..watchTasks(patient),
      child: _TasksView(patient: patient),
    );
  }
}

class _TasksView extends StatefulWidget {
  const _TasksView({required this.patient});

  final PatientEntity patient;

  @override
  State<_TasksView> createState() => _TasksViewState();
}

class _TasksViewState extends State<_TasksView> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskListCubit, TaskListState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.lastMessage != current.lastMessage,
      listener: (context, state) {
        if (state.hasError) {
          _showSnack(context, state.errorMessage ?? 'Unexpected error');
          context.read<TaskListCubit>().clearFeedback();
        } else if (state.lastMessage != null) {
          _showSnack(context, state.lastMessage!);
          context.read<TaskListCubit>().clearFeedback();
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.patient.fullName,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              if (widget.patient.code != null &&
                  widget.patient.code!.isNotEmpty)
                Text(
                  widget.patient.code!,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _openCreateTaskSheet,
          icon: const Icon(Icons.add_task),
          label: const Text('Add Task'),
        ),
        body: SafeArea(
          child: BlocBuilder<TaskListCubit, TaskListState>(
            builder: (context, state) {
              final theme = Theme.of(context);

              if (state.isLoading && state.tasks.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              final tasks = state.visibleTasks;

              return DecoratedBox(
                // UI improved: gradient canvas mirrors refreshed dashboard style.
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.surfaceVariant.withValues(alpha: 0.22),
                      theme.colorScheme.surface,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<TaskListCubit>().watchTasks(widget.patient);
                  },
                  child: ListView(
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                    children: [
                      _PatientSummary(
                        patient: widget.patient,
                        isLoading: state.isLoading,
                      ),
                      const SizedBox(height: 20),
                      _StatusFilter(filter: state.filter),
                      const SizedBox(height: 20),
                      if (tasks.isEmpty)
                        const _EmptyTasksView()
                      else
                        ...tasks.map(
                          (task) => Padding(
                            padding: const EdgeInsets.only(bottom: 18),
                            child: _TaskListCard(
                              task: task,
                              onEdit: () => _openEditTaskSheet(task),
                              onToggleComplete: (isDone) =>
                                  _toggleTask(task, isDone),
                              onDelete: () => _confirmDelete(task),
                              onSnooze: (duration) =>
                                  _snoozeTask(task, duration),
                              onPickReminder: () => _pickCustomReminder(task),
                              onMarkPending: () =>
                                  _setStatus(task, TaskStatus.pending),
                              onMarkDone: () =>
                                  _setStatus(task, TaskStatus.done),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _openCreateTaskSheet() async {
    final cubit = context.read<TaskListCubit>();
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: TaskFormSheet(patientId: widget.patient.id!),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      _showSnack(context, 'Task saved');
    }
  }

  Future<void> _openEditTaskSheet(TaskEntity task) async {
    final cubit = context.read<TaskListCubit>();
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: TaskFormSheet(patientId: widget.patient.id!, initialTask: task),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      _showSnack(context, 'Task updated');
    }
  }

  Future<void> _toggleTask(TaskEntity task, bool isDone) {
    final cubit = context.read<TaskListCubit>();
    final newStatus = isDone ? TaskStatus.done : TaskStatus.pending;
    return cubit
        .changeStatus(
          task.id!,
          newStatus,
          reminderAt: isDone ? null : task.reminderAt,
          repeatInterval: isDone
              ? TaskRepeatInterval.none
              : task.repeatInterval,
        )
        .then((_) {});
  }

  Future<void> _setStatus(TaskEntity task, TaskStatus status) {
    return context
        .read<TaskListCubit>()
        .changeStatus(
          task.id!,
          status,
          reminderAt: status == TaskStatus.pending ? task.reminderAt : null,
          repeatInterval: status == TaskStatus.done
              ? TaskRepeatInterval.none
              : task.repeatInterval,
        )
        .then((_) {});
  }

  Future<void> _snoozeTask(TaskEntity task, Duration duration) {
    final reminder = DateTime.now().add(duration);
    return context
        .read<TaskListCubit>()
        .changeStatus(
          task.id!,
          TaskStatus.snooze,
          reminderAt: reminder,
          repeatInterval: TaskRepeatInterval.none,
        )
        .then((_) {});
  }

  Future<void> _pickCustomReminder(TaskEntity task) async {
    final reminder = await _selectReminder(initial: task.reminderAt);
    if (reminder == null || !mounted) return;
    await context.read<TaskListCubit>().changeStatus(
      task.id!,
      TaskStatus.snooze,
      reminderAt: reminder,
      repeatInterval: TaskRepeatInterval.none,
    );
  }

  Future<void> _confirmDelete(TaskEntity task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete task'),
        content: Text('Are you sure you want to delete "${task.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (!mounted) return;

    if (confirmed == true) {
      await context.read<TaskListCubit>().deleteTask(task.id!);
    }
  }

  Future<DateTime?> _selectReminder({DateTime? initial}) async {
    final now = DateTime.now();
    final initialDate = initial ?? now;
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (!mounted) return null;
    if (pickedDate == null) return null;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial ?? now),
    );
    if (!mounted) return null;
    if (pickedTime == null) return null;

    return DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _PatientSummary extends StatelessWidget {
  const _PatientSummary({required this.patient, required this.isLoading});

  final PatientEntity patient;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onPrimary = theme.colorScheme.onPrimary;
    final gradientEnd = Color.lerp(
      theme.colorScheme.primary,
      theme.colorScheme.secondary,
      0.25,
    )!;
    final details = <_SummaryPill>[];

    if (patient.code?.isNotEmpty == true) {
      details.add(
        _SummaryPill(icon: Icons.badge_outlined, label: 'ID ${patient.code}'),
      );
    }
    if (patient.phoneNumber?.isNotEmpty == true) {
      details.add(
        _SummaryPill(icon: Icons.call_outlined, label: patient.phoneNumber!),
      );
    }
    if (patient.email?.isNotEmpty == true) {
      details.add(
        _SummaryPill(icon: Icons.email_outlined, label: patient.email!),
      );
    }

    return AnimatedOpacity(
      // UI improved: gradient hero card highlights patient context.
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
              color: theme.colorScheme.primary.withValues(alpha: 0.24),
              blurRadius: 32,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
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
                      color: onPrimary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _initialsFromName(patient.fullName),
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          patient.fullName,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: onPrimary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2,
                          ),
                        ),
                        if (patient.address?.isNotEmpty == true) ...[
                          const SizedBox(height: 6),
                          Text(
                            patient.address!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: onPrimary.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              if (details.isNotEmpty) ...[
                const SizedBox(height: 18),
                Wrap(spacing: 8, runSpacing: 8, children: details),
              ],
              if (patient.note?.isNotEmpty == true) ...[
                const SizedBox(height: 18),
                Text(
                  patient.note!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: onPrimary.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryPill extends StatelessWidget {
  const _SummaryPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.onPrimary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.onPrimary),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

String _initialsFromName(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return '--';
  final parts = trimmed
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .toList();
  if (parts.isEmpty) return '--';
  if (parts.length == 1) return parts.first[0].toUpperCase();
  return '${parts.first[0].toUpperCase()}${parts.last[0].toUpperCase()}';
}

class _StatusFilter extends StatelessWidget {
  const _StatusFilter({required this.filter});

  final TaskStatus? filter;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TaskListCubit>();
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Task status',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _StatusFilterChip(
              label: 'All',
              selected: filter == null,
              accent: theme.colorScheme.primary,
              onSelected: () => cubit.setFilter(null),
            ),
            ...TaskStatus.values.map(
              (status) => _StatusFilterChip(
                label: _taskStatusLabel(status),
                selected: filter == status,
                accent: _statusColor(status, theme.colorScheme),
                onSelected: () => cubit.setFilter(status),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatusFilterChip extends StatelessWidget {
  const _StatusFilterChip({
    required this.label,
    required this.selected,
    required this.accent,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final Color accent;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final background = selected
        ? accent.withValues(alpha: 0.18)
        : theme.colorScheme.surface.withValues(alpha: 0.8);
    final borderColor = selected
        ? accent.withValues(alpha: 0.6)
        : theme.colorScheme.outline.withValues(alpha: 0.3);
    final textColor = selected ? accent : theme.colorScheme.onSurfaceVariant;

    return ChoiceChip(
      label: Text(label),
      labelStyle: theme.textTheme.labelLarge?.copyWith(
        color: textColor,
        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
      ),
      selected: selected,
      onSelected: (_) => onSelected(),
      backgroundColor: background,
      selectedColor: background,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: borderColor),
      ),
    );
  }
}

class _TaskListCard extends StatelessWidget {
  const _TaskListCard({
    required this.task,
    required this.onEdit,
    required this.onToggleComplete,
    required this.onDelete,
    required this.onSnooze,
    required this.onPickReminder,
    required this.onMarkPending,
    required this.onMarkDone,
  });

  final TaskEntity task;
  final VoidCallback onEdit;
  final ValueChanged<bool> onToggleComplete;
  final VoidCallback onDelete;
  final ValueChanged<Duration> onSnooze;
  final VoidCallback onPickReminder;
  final VoidCallback onMarkPending;
  final VoidCallback onMarkDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDone = task.status == TaskStatus.done;
    final dueText = _formatDue(task.dueAt);
    final reminderText = _formatReminder(task.reminderAt);
    final accent = _statusColor(task.status, theme.colorScheme);

    return AnimatedContainer(
      // UI improved: gradient task card with status accent glow.
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [accent.withValues(alpha: 0.16), theme.colorScheme.surface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: accent.withValues(alpha: 0.22)),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.18),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 18, 16, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Transform.scale(
                  scale: 1.1,
                  child: Checkbox(
                    value: isDone,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    checkColor: Colors.white,
                    onChanged: (value) => onToggleComplete(value ?? false),
                    side: BorderSide(
                      color: accent.withValues(alpha: 0.6),
                      width: 1.4,
                    ),
                    fillColor: MaterialStateProperty.resolveWith((states) {
                      if (states.contains(MaterialState.selected)) {
                        return accent;
                      }
                      return Colors.white;
                    }),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              task.title,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: theme.colorScheme.onSurface,
                                decoration: isDone
                                    ? TextDecoration.lineThrough
                                    : null,
                                decorationThickness: 2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          _TaskMenu(
                            task: task,
                            onEdit: onEdit,
                            onDelete: onDelete,
                            onSnooze: onSnooze,
                            onPickReminder: onPickReminder,
                            onMarkPending: onMarkPending,
                            onMarkDone: onMarkDone,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _TaskStatusChip(status: task.status),
                      if (task.description?.isNotEmpty == true) ...[
                        const SizedBox(height: 10),
                        Text(
                          task.description!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                      if (dueText != null ||
                          reminderText != null ||
                          task.repeatInterval != TaskRepeatInterval.none) ...[
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          children: [
                            if (dueText != null)
                              _InfoRow(
                                icon: Icons.event_outlined,
                                label: dueText,
                                accent: accent,
                              ),
                            if (reminderText != null)
                              _InfoRow(
                                icon: Icons.alarm_outlined,
                                label: reminderText,
                                accent: accent,
                              ),
                            if (task.repeatInterval != TaskRepeatInterval.none)
                              _InfoRow(
                                icon: Icons.repeat,
                                label: _repeatIntervalLabel(
                                  task.repeatInterval,
                                ),
                                accent: accent,
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String? _formatDue(DateTime? dueAt) {
    if (dueAt == null) return null;
    return DateFormat('EEE, MMM d').format(dueAt);
  }

  String? _formatReminder(DateTime? reminderAt) {
    if (reminderAt == null) return null;
    return DateFormat('MMM d, h:mm a').format(reminderAt);
  }
}

class _TaskStatusChip extends StatelessWidget {
  const _TaskStatusChip({required this.status});

  final TaskStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _statusColor(status, theme.colorScheme);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.25),
            color.withValues(alpha: 0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_taskStatusIcon(status), size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            _taskStatusLabel(status),
            style: theme.textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.accent,
  });

  final IconData icon;
  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: accent),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

enum _TaskMenuAction {
  edit,
  markPending,
  markDone,
  snoozeHour,
  snoozeDay,
  customReminder,
  delete,
}

class _TaskMenu extends StatelessWidget {
  const _TaskMenu({
    required this.task,
    required this.onEdit,
    required this.onDelete,
    required this.onSnooze,
    required this.onPickReminder,
    required this.onMarkPending,
    required this.onMarkDone,
  });

  final TaskEntity task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ValueChanged<Duration> onSnooze;
  final VoidCallback onPickReminder;
  final VoidCallback onMarkPending;
  final VoidCallback onMarkDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopupMenuButton<_TaskMenuAction>(
      icon: Icon(
        Icons.more_vert_rounded,
        color: theme.colorScheme.onSurfaceVariant,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      color: theme.colorScheme.surface,
      onSelected: (action) {
        switch (action) {
          case _TaskMenuAction.edit:
            onEdit();
            break;
          case _TaskMenuAction.markPending:
            onMarkPending();
            break;
          case _TaskMenuAction.markDone:
            onMarkDone();
            break;
          case _TaskMenuAction.snoozeHour:
            onSnooze(const Duration(hours: 1));
            break;
          case _TaskMenuAction.snoozeDay:
            onSnooze(const Duration(days: 1));
            break;
          case _TaskMenuAction.customReminder:
            onPickReminder();
            break;
          case _TaskMenuAction.delete:
            onDelete();
            break;
        }
      },
      itemBuilder: (context) {
        return [
          const PopupMenuItem(value: _TaskMenuAction.edit, child: Text('Edit')),
          if (task.status != TaskStatus.pending)
            const PopupMenuItem(
              value: _TaskMenuAction.markPending,
              child: Text('Mark as pending'),
            ),
          if (task.status != TaskStatus.done)
            const PopupMenuItem(
              value: _TaskMenuAction.markDone,
              child: Text('Mark as done'),
            ),
          const PopupMenuDivider(),
          const PopupMenuItem(
            value: _TaskMenuAction.snoozeHour,
            child: Text('Snooze for 1 hour'),
          ),
          const PopupMenuItem(
            value: _TaskMenuAction.snoozeDay,
            child: Text('Snooze until tomorrow'),
          ),
          const PopupMenuItem(
            value: _TaskMenuAction.customReminder,
            child: Text('Pick reminder…'),
          ),
          const PopupMenuDivider(),
          const PopupMenuItem(
            value: _TaskMenuAction.delete,
            child: Text('Delete'),
          ),
        ];
      },
    );
  }
}

class _EmptyTasksView extends StatelessWidget {
  const _EmptyTasksView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 12),
      child: Center(
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 68,
                  width: 68,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        theme.colorScheme.primary.withValues(alpha: 0.25),
                        theme.colorScheme.primary.withValues(alpha: 0.08),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    Icons.checklist_rtl,
                    size: 32,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'No tasks yet',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'Add follow-up tasks and reminders to stay on top of this patient\'s plan.',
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

class TaskFormSheet extends StatefulWidget {
  const TaskFormSheet({super.key, required this.patientId, this.initialTask});

  final int patientId;
  final TaskEntity? initialTask;

  @override
  State<TaskFormSheet> createState() => _TaskFormSheetState();
}

class _TaskFormSheetState extends State<TaskFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  TaskStatus _status = TaskStatus.pending;
  DateTime? _dueAt;
  DateTime? _reminderAt;
  TaskRepeatInterval _repeatInterval = TaskRepeatInterval.none;

  @override
  void initState() {
    super.initState();
    final task = widget.initialTask;
    _titleController = TextEditingController(text: task?.title ?? '');
    _descriptionController = TextEditingController(
      text: task?.description ?? '',
    );
    _status = task?.status ?? TaskStatus.pending;
    _dueAt = task?.dueAt;
    _reminderAt = task?.reminderAt;
    _repeatInterval = task?.repeatInterval ?? TaskRepeatInterval.none;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;
    final cubit = context.watch<TaskListCubit>();
    final state = cubit.state;
    final isEditing = widget.initialTask != null;

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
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
                      isEditing ? 'Edit Task' : 'New Task',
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
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.sentences,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Title is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(),
                  ),
                  minLines: 2,
                  maxLines: 4,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<TaskStatus>(
                  initialValue: _status,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  items: TaskStatus.values
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(_taskStatusLabel(status)),
                        ),
                      )
                      .toList(),
                  onChanged: state.isActionInProgress
                      ? null
                      : (value) {
                          if (value != null) {
                            setState(() {
                              _status = value;
                              if (_status == TaskStatus.done) {
                                _reminderAt = null;
                                _repeatInterval = TaskRepeatInterval.none;
                              }
                            });
                          }
                        },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: state.isActionInProgress
                            ? null
                            : _pickDueDate,
                        icon: const Icon(Icons.event),
                        label: Text(
                          _dueAt == null
                              ? 'Due date'
                              : DateFormat('EEE, MMM d').format(_dueAt!),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      onPressed: state.isActionInProgress
                          ? null
                          : () => setState(() => _dueAt = null),
                      icon: const Icon(Icons.clear),
                      tooltip: 'Clear due date',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: state.isActionInProgress
                            ? null
                            : _pickReminder,
                        icon: const Icon(Icons.alarm),
                        label: Text(
                          _reminderAt == null
                              ? 'Reminder'
                              : DateFormat(
                                  'MMM d, h:mm a',
                                ).format(_reminderAt!),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      onPressed: state.isActionInProgress
                          ? null
                          : () => setState(() {
                              _reminderAt = null;
                              _repeatInterval = TaskRepeatInterval.none;
                            }),
                      icon: const Icon(Icons.clear),
                      tooltip: 'Clear reminder',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<TaskRepeatInterval>(
                  initialValue: _repeatInterval,
                  decoration: const InputDecoration(
                    labelText: 'Repeat',
                    border: OutlineInputBorder(),
                  ),
                  items: TaskRepeatInterval.values
                      .map(
                        (interval) => DropdownMenuItem(
                          value: interval,
                          child: Text(_repeatIntervalLabel(interval)),
                        ),
                      )
                      .toList(),
                  onChanged:
                      state.isActionInProgress || _status == TaskStatus.done
                      ? null
                      : (value) {
                          if (value != null) {
                            setState(() => _repeatInterval = value);
                          }
                        },
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: state.isActionInProgress ? null : _submit,
                  child: state.isActionInProgress
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(isEditing ? 'Save changes' : 'Create task'),
                ),
                if (state.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      state.errorMessage ?? 'Could not save task',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueAt ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
    );
    if (!mounted) return;
    if (picked != null) {
      setState(() {
        _dueAt = DateTime(picked.year, picked.month, picked.day);
      });
    }
  }

  Future<void> _pickReminder() async {
    final reminder = await _selectReminder(initial: _reminderAt ?? _dueAt);
    if (reminder != null) {
      setState(() => _reminderAt = reminder);
    }
  }

  Future<DateTime?> _selectReminder({DateTime? initial}) async {
    final now = DateTime.now();
    final initialDate = initial ?? now;
    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (!mounted) return null;
    if (date == null) return null;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial ?? now),
    );
    if (!mounted) return null;
    if (time == null) return null;

    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final cubit = context.read<TaskListCubit>();
    final isEditing = widget.initialTask != null;

    if (isEditing) {
      final updated = widget.initialTask!.copyWith(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        status: _status,
        dueAt: _dueAt,
        reminderAt: _reminderAt,
        repeatInterval: _repeatInterval,
      );

      final success = await cubit.updateTask(updated);
      if (!mounted) return;
      if (success) {
        Navigator.of(context).pop(true);
      }
    } else {
      final form = TaskForm(
        patientId: widget.patientId,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        status: _status,
        dueAt: _dueAt,
        reminderAt: _reminderAt,
        repeatInterval: _repeatInterval,
      );

      final success = await cubit.addTask(form);
      if (!mounted) return;
      if (success) {
        Navigator.of(context).pop(true);
      }
    }
  }
}

String _taskStatusLabel(TaskStatus status) {
  switch (status) {
    case TaskStatus.pending:
      return 'Pending';
    case TaskStatus.done:
      return 'Done';
    case TaskStatus.snooze:
      return 'Snoozed';
  }
}

IconData _taskStatusIcon(TaskStatus status) {
  switch (status) {
    case TaskStatus.pending:
      return Icons.notifications_active_outlined;
    case TaskStatus.done:
      return Icons.check_circle_outline;
    case TaskStatus.snooze:
      return Icons.schedule_outlined;
  }
}

Color _statusColor(TaskStatus status, ColorScheme scheme) {
  switch (status) {
    case TaskStatus.pending:
      return scheme.primary;
    case TaskStatus.done:
      return scheme.secondary;
    case TaskStatus.snooze:
      return scheme.tertiary;
  }
}

String _repeatIntervalLabel(TaskRepeatInterval interval) {
  switch (interval) {
    case TaskRepeatInterval.none:
      return 'One-time';
    case TaskRepeatInterval.daily:
      return 'Daily';
    case TaskRepeatInterval.weekly:
      return 'Weekly';
    case TaskRepeatInterval.monthly:
      return 'Monthly';
  }
}
