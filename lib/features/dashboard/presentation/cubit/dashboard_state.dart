part of 'dashboard_cubit.dart';

class DashboardState {
  const DashboardState({
    this.isLoading = false,
    this.summary,
    this.errorMessage,
  });

  final bool isLoading;
  final DashboardSummary? summary;
  final String? errorMessage;

  DashboardState copyWith({
    bool? isLoading,
    DashboardSummary? summary,
    String? errorMessage,
  }) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      summary: summary ?? this.summary,
      errorMessage: errorMessage,
    );
  }
}
