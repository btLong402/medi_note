import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:medi_note/core/constants/task_status.dart';
import 'package:medi_note/core/di/injection_container.dart';
import 'package:medi_note/core/router/app_routes.dart';
import 'package:medi_note/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:medi_note/features/dashboard/domain/entities/upcoming_reminder.dart';
import 'package:medi_note/features/dashboard/presentation/cubit/dashboard_cubit.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late final DateFormat _timeFormatter;

  @override
  void initState() {
    super.initState();
    _timeFormatter = DateFormat('MMM d • HH:mm');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DashboardCubit>()..start(),
      child: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          final theme = Theme.of(context);
          return Scaffold(
            backgroundColor: theme.colorScheme.surface,
            appBar: AppBar(
              scrolledUnderElevation: 0,
              titleSpacing: 16,
              title: Text(
                'Dashboard',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () => context.push(AppRoutes.patientsPage),
                  icon: const Icon(Icons.people_outline),
                  tooltip: 'Patients',
                ),
              ],
            ),
            body: DecoratedBox(
              // UI improved: adds subtle gradient canvas for modern depth.
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.surfaceVariant.withValues(alpha: 0.32),
                    theme.colorScheme.surface,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: _buildBody(context, state),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, DashboardState state) {
    if (state.isLoading && state.summary == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null && state.summary == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(state.errorMessage!),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.read<DashboardCubit>().start(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final summary =
        state.summary ??
        const DashboardSummary(
          totalPatients: 0,
          pendingTasks: 0,
          upcomingReminders: [],
        );

    final theme = Theme.of(context);
    return RefreshIndicator(
      onRefresh: () async => context.read<DashboardCubit>().start(),
      child: ListView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          _SummaryHeader(summary: summary, isLoading: state.isLoading),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 600;
              final double cardWidth = isWide
                  ? (constraints.maxWidth - 12) / 2
                  : constraints.maxWidth;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: cardWidth,
                    child: _StatCard(
                      label: 'Patients',
                      value: summary.totalPatients.toString(),
                      icon: Icons.people_alt_outlined,
                      accentColor: theme.colorScheme.primary,
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: _StatCard(
                      label: 'Pending tasks',
                      value: summary.pendingTasks.toString(),
                      icon: Icons.assignment_late_outlined,
                      accentColor: theme.colorScheme.secondary,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          _buildUpcomingSection(context, summary.upcomingReminders),
        ],
      ),
    );
  }

  Widget _buildUpcomingSection(
    BuildContext context,
    List<UpcomingReminder> reminders,
  ) {
    if (reminders.isEmpty) {
      final theme = Theme.of(context);
      return Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.alarm_add,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Upcoming reminders',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'No scheduled reminders yet. Create tasks with reminders to keep everything on track.',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      );
    }

    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
            child: Row(
              children: [
                Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        theme.colorScheme.secondary.withValues(alpha: 0.24),
                        theme.colorScheme.secondary.withValues(alpha: 0.08),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.upcoming_outlined,
                    color: theme.colorScheme.secondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Upcoming reminders',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ...List.generate(reminders.length, (index) {
            final reminder = reminders[index];
            return Column(
              children: [
                _ReminderTile(
                  reminder: reminder,
                  timeFormatter: _timeFormatter,
                  onTap: () => _openTaskList(context, reminder),
                ),
                if (index != reminders.length - 1) const Divider(height: 1),
              ],
            );
          }),
        ],
      ),
    );
  }

  void _openTaskList(BuildContext context, UpcomingReminder reminder) {
    context.goNamed(
      'patientTasks',
      pathParameters: {'patientId': reminder.patientId.toString()},
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.accentColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onAccent =
        ThemeData.estimateBrightnessForColor(accentColor) == Brightness.dark
        ? Colors.white
        : Colors.black;
    return AnimatedContainer(
      // UI improved: gradient stat cards with soft glow.
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            accentColor.withValues(alpha: 0.16),
            accentColor.withValues(alpha: 0.04),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: accentColor.withValues(alpha: 0.12)),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Icon(icon, size: 24, color: onAccent),
              ),
            ),
            const SizedBox(height: 16),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeOutBack,
              switchOutCurve: Curves.easeIn,
              child: Text(
                value,
                key: ValueKey(value),
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final TaskStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visuals = _StatusVisuals.resolve(theme, status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: visuals.background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        status.name,
        style: theme.textTheme.labelMedium?.copyWith(color: visuals.accent),
      ),
    );
  }
}

class _SummaryHeader extends StatelessWidget {
  const _SummaryHeader({required this.summary, required this.isLoading});

  final DashboardSummary summary;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradientEnd = Color.lerp(
      theme.colorScheme.primary,
      theme.colorScheme.secondary,
      0.25,
    )!;
    final onPrimary = theme.colorScheme.onPrimary;
    return AnimatedOpacity(
      // UI improved: hero header with gradient spotlight.
      duration: const Duration(milliseconds: 300),
      opacity: isLoading ? 0.7 : 1,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.colorScheme.primary, gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.primary.withValues(alpha: 0.22),
              blurRadius: 36,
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Today\'s overview',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Icon(
                    Icons.dashboard_customize_outlined,
                    color: onPrimary.withValues(alpha: 0.8),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Patients under care',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: onPrimary.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                summary.totalPatients.toString(),
                style: theme.textTheme.displayMedium?.copyWith(
                  color: onPrimary,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Pending tasks: ${summary.pendingTasks}',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: onPrimary.withValues(alpha: 0.9),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReminderTile extends StatelessWidget {
  const _ReminderTile({
    required this.reminder,
    required this.timeFormatter,
    required this.onTap,
  });

  final UpcomingReminder reminder;
  final DateFormat timeFormatter;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visuals = _StatusVisuals.resolve(theme, reminder.status);
    final subtitle =
        '${reminder.patientName} • ${timeFormatter.format(reminder.reminderAt)}';
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Row(
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      visuals.accent.withValues(alpha: 0.22),
                      visuals.accent.withValues(alpha: 0.08),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _iconForStatus(reminder.status),
                  color: visuals.accent,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reminder.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _StatusChip(status: reminder.status),
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right,
                color: theme.colorScheme.outline.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusVisuals {
  const _StatusVisuals({required this.background, required this.accent});

  final Color background;
  final Color accent;

  static _StatusVisuals resolve(ThemeData theme, TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        final accent = theme.colorScheme.primary;
        return _StatusVisuals(
          background: accent.withValues(alpha: 0.1),
          accent: accent,
        );
      case TaskStatus.snooze:
        final accent = theme.colorScheme.tertiary;
        return _StatusVisuals(
          background: accent.withValues(alpha: 0.1),
          accent: accent,
        );
      case TaskStatus.done:
        final accent = theme.colorScheme.secondary;
        return _StatusVisuals(
          background: accent.withValues(alpha: 0.1),
          accent: accent,
        );
    }
  }
}

IconData _iconForStatus(TaskStatus status) {
  switch (status) {
    case TaskStatus.pending:
      return Icons.notifications_active_outlined;
    case TaskStatus.snooze:
      return Icons.schedule_outlined;
    case TaskStatus.done:
      return Icons.check_circle_outline;
  }
}
