import 'dart:async';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class CustomRefreshIndicator extends StatefulWidget {
  const CustomRefreshIndicator({
    super.key,
    required this.onRefresh,
    this.onLoadMore,
    this.controller,
    this.appBar,
    this.canScroll = true,
    required this.slivers,
  });

  final Future<void> Function() onRefresh;
  final Future<void> Function()? onLoadMore;
  final ScrollController? controller;
  final SliverAppBar? appBar;
  final bool canScroll;
  final List<Widget> slivers;

  @override
  State<CustomRefreshIndicator> createState() => _CustomRefreshIndicatorState();
}

class _CustomRefreshIndicatorState extends State<CustomRefreshIndicator> {
  static const double _loadMoreTriggerThreshold = 64.0;

  bool _isLoadingMore = false;
  bool _isRefreshing = false;
  double _loadMoreExtent = 0.0;
  double? _lastLoadMoreMaxScrollExtent;

  Completer<void>? _refreshCompleter;
  late ScrollController _effectiveController;

  @override
  void initState() {
    super.initState();
    _effectiveController = widget.controller ?? ScrollController();
  }

  @override
  void didUpdateWidget(covariant CustomRefreshIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _effectiveController = widget.controller ?? ScrollController();
    }
  }

  @override
  void dispose() {
    _effectiveController.dispose();
    super.dispose();
  }

  bool _handleScrollNotification(ScrollNotification n) {
    if (widget.onLoadMore == null || _isLoadingMore || _isRefreshing) {
      return false;
    }
    final metrics = n.metrics;
    if (metrics.axis != Axis.vertical || metrics.maxScrollExtent <= 0) {
      return false;
    }

    final overscroll = metrics.pixels - metrics.maxScrollExtent;
    if (overscroll >= 0) {
      setState(() => _loadMoreExtent = overscroll);
    }

    final closeToBottom = metrics.extentAfter <= _loadMoreTriggerThreshold;
    final atBottom = overscroll >= 0 && metrics.extentAfter == 0.0;
    final scrollIdle =
        n is ScrollEndNotification ||
        (n is UserScrollNotification && n.direction == ScrollDirection.idle) ||
        atBottom;

    if ((closeToBottom || atBottom) && scrollIdle) {
      if (_lastLoadMoreMaxScrollExtent != metrics.maxScrollExtent) {
        _loadMore(metrics.maxScrollExtent);
      }
    }
    return false;
  }

  Future<void> _onRefreshGuarded() {
    if (_isRefreshing) {
      return _refreshCompleter?.future ?? Future.value();
    }
    _isRefreshing = true;
    _refreshCompleter = Completer<void>();
    setState(() => _lastLoadMoreMaxScrollExtent = null);

    () async {
      try {
        await widget.onRefresh();
      } finally {
        if (mounted) setState(() => _isRefreshing = false);
        _refreshCompleter?.complete();
        _refreshCompleter = null;
      }
    }();

    return _refreshCompleter!.future;
  }

  Future<void> _loadMore(double currentMaxScrollExtent) async {
    _lastLoadMoreMaxScrollExtent = currentMaxScrollExtent;
    setState(() => _isLoadingMore = true);
    await widget.onLoadMore?.call();
    if (!mounted) return;
    setState(() => _isLoadingMore = false);
  }

  Widget _buildLoadMoreIndicator(BuildContext context) {
    const curve = Interval(0.4, 0.8, curve: Curves.easeInOut);
    final clampedExtent = _loadMoreExtent.clamp(0.0, 100.0);
    final opacity = _isLoadingMore
        ? 1.0
        : curve.transform(clampedExtent / 100.0).clamp(0.0, 1.0);

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: AnimatedOpacity(
          opacity: opacity,
          duration: const Duration(milliseconds: 150),
          child: const Center(
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2.0),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: _handleScrollNotification,
      child: CustomScrollView(
        controller: _effectiveController,
        physics: widget.canScroll
            ? const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              )
            : const NeverScrollableScrollPhysics(),
        slivers: [
          CupertinoSliverRefreshControl(
            builder:
                (
                  context,
                  mode,
                  pulledExtent,
                  triggerDistance,
                  indicatorExtent,
                ) => _buildPlatformIndicator(
                  context,
                  mode,
                  pulledExtent,
                  triggerDistance,
                  indicatorExtent,
                ),
            onRefresh: _onRefreshGuarded,
          ),
          if (widget.appBar != null) widget.appBar!,
          ...widget.slivers,
          if (widget.onLoadMore != null) _buildLoadMoreIndicator(context),
        ],
      ),
    );
  }

  Widget _buildPlatformIndicator(
    BuildContext context,
    RefreshIndicatorMode mode,
    double pulledExtent,
    double triggerDistance,
    double indicatorExtent,
  ) {
    const curve = Interval(0.4, 0.8, curve: Curves.easeInOut);
    final progress = min(pulledExtent / triggerDistance, 1.0);
    final opacity = curve.transform(progress);

    final isApple = Theme.of(context).platform == TargetPlatform.iOS;
    final isDragging = mode == RefreshIndicatorMode.drag;

    final indicator = isDragging
        ? Icon(
            Icons.arrow_downward,
            color: Colors.grey.withValues(alpha: 0.6),
            size: isApple ? 34 : 24,
          )
        : (isApple
              ? const CupertinoActivityIndicator(radius: 14)
              : const CircularProgressIndicator(strokeWidth: 2));

    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Opacity(opacity: opacity, child: indicator),
      ),
    );
  }
}
