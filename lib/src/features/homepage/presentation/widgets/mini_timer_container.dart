import 'package:dots/src/features/homepage/presentation/widgets/more_timer_button.dart';
import 'package:dots/src/features/homepage/presentation/widgets/add_timer_page.dart';
import 'package:dots/src/features/homepage/presentation/widgets/mini_timer_manage_sheet.dart';
import 'package:dots/src/features/homepage/presentation/widgets/mini_timer_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/homepage/domain/entities/timer_entity.dart';
import 'package:dots/src/features/homepage/domain/usecases/get_timers.dart';
import 'package:dots/src/features/homepage/domain/usecases/set_default_timer.dart';
import 'package:dots/src/features/homepage/domain/usecases/upsert_timer.dart';
import 'package:dots/src/features/timer/bloc/timer_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_event.dart';
import 'package:dots/src/features/timer/timer_menu.dart';
import 'package:dots/src/routing/app_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MiniTimerContainer extends StatefulWidget {
  const MiniTimerContainer({super.key});

  @override
  _MiniTimerContainerState createState() => _MiniTimerContainerState();
}

class _MiniTimerContainerState extends State<MiniTimerContainer> {
  static const int _maxHomepageTimers = 5;

  final List<HomepageTimerItem> _allTimers = [];
  final Set<String> _displayedTimerIds = {};
  bool _isLoading = true;

  late final GetTimers _getTimers;
  late final UpsertTimer _upsertTimer;
  late final SetDefaultTimer _setDefaultTimer;

  final List<Color> _timerColors = const [
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.red,
    Colors.teal,
    Colors.amber,
    Colors.pink,
  ];

  @override
  void initState() {
    super.initState();
    _getTimers = context.read<GetTimers>();
    _upsertTimer = context.read<UpsertTimer>();
    _setDefaultTimer = context.read<SetDefaultTimer>();
    _loadTimers();
  }

  @override
  void dispose() {
    // Defensive reset in case this widget is disposed while a modal flow is active.
    AppRouter.showNavbar.value = true;
    super.dispose();
  }

  Future<void> _loadTimers() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final timers = await _getTimers();
      if (!mounted) return;

      setState(() {
        _allTimers
          ..clear()
          ..addAll(timers.map(HomepageTimerItem.fromEntity));

        _displayedTimerIds
          ..clear()
          ..addAll(
            _allTimers.take(_maxHomepageTimers).map((timer) => timer.id),
          );

        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to load timers right now.')),
      );
    }
  }

  void _openTimerMenu(HomepageTimerItem timer) async {
    final durationSeconds = timer.durationSeconds;

    final previousNavbarVisibility = AppRouter.showNavbar.value;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppRouter.showNavbar.value = false;
    });

    final result = await Navigator.of(context).push<AddTimerFormResult>(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) =>
              TimerBloc()..add(TimerDurationChanged(durationSeconds)),
          child: TimerMenu(
            timerId: timer.id,
            timerName: timer.name,
            timerColor: timer.color,
            timerDurationSeconds: durationSeconds,
            timerColors: _timerColors,
          ),
        ),
      ),
    );

    if (mounted) {
      AppRouter.showNavbar.value = previousNavbarVisibility;
    }

    if (result != null && mounted) {
      try {
        await _upsertTimer(
          TimerEntity(
            id: timer.id,
            title: result.name,
            durationSeconds: result.durationSeconds,
            colorHex: result.color.value,
            isDefault: timer.isDefault,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        );
        await _loadTimers();
      } catch (_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Unable to save changes.')),
        );
      }
    }
  }

  String _formatDurationLabel(int totalSeconds) {
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    if (hours > 0 && minutes > 0) return '${hours}hr${minutes}min';
    if (hours > 0) return '${hours}hr';
    if (minutes > 0) return '${minutes}min';
    return '${seconds}s';
  }

  Future<void> _showAddTimerDialog() async {
    final defaultColor =
        _timerColors[(_allTimers.length) % _timerColors.length];
    final defaultName = 'Timer ${_allTimers.length + 1}';

    final previousNavbarVisibility = AppRouter.showNavbar.value;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppRouter.showNavbar.value = false;
    });

    final result = await Navigator.of(context).push<AddTimerFormResult>(
      MaterialPageRoute(
        builder: (_) => AddTimerPage(
          timerColors: _timerColors,
          defaultColor: defaultColor,
          defaultName: defaultName,
        ),
      ),
    );

    if (mounted) {
      AppRouter.showNavbar.value = previousNavbarVisibility;
    }

    if (result == null) return;

    final now = DateTime.now();
    final shouldBeDefault = _allTimers.isEmpty;

    try {
      await _upsertTimer(
        TimerEntity(
          id: '',
          title: result.name,
          durationSeconds: result.durationSeconds,
          colorHex: result.color.value,
          isDefault: shouldBeDefault,
          createdAt: now,
          updatedAt: now,
        ),
      );

      await _loadTimers();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to save timer. Please try again.'),
        ),
      );
    }
  }

  Future<void> _showManageTimersModal() async {
    final previousNavbarVisibility = AppRouter.showNavbar.value;
    AppRouter.showNavbar.value = false;
    try {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: const Color(0xff001730),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (sheetContext) {
          return StatefulBuilder(
            builder: (context, setModalState) {
              return MiniTimerManageSheet(
                maxHomepageTimers: _maxHomepageTimers,
                timers: _allTimers,
                displayedTimerIds: _displayedTimerIds,
                formatDurationLabel: _formatDurationLabel,
                onRunPressed: (timer) {
                  Navigator.of(sheetContext).pop();
                  _openTimerMenu(timer);
                },
                onSetDefaultPressed: (timer) async {
                  await _setDefaultTimer(timer.id);
                  await _loadTimers();
                  setModalState(() {});
                },
                onToggleDisplayed: (timerId, checked) {
                  setState(() {
                    if (checked) {
                      if (_displayedTimerIds.length < _maxHomepageTimers) {
                        _displayedTimerIds.add(timerId);
                      }
                    } else {
                      _displayedTimerIds.remove(timerId);
                    }
                  });
                  setModalState(() {});
                },
                onAddTimerPressed: () async {
                  await _showAddTimerDialog();
                  setModalState(() {});
                },
                onDonePressed: () => Navigator.of(sheetContext).pop(),
              );
            },
          );
        },
      );
    } finally {
      AppRouter.showNavbar.value = previousNavbarVisibility;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Skeletonizer(
        enabled: true,
        child: Container(
          height: 170,
          decoration: BoxDecoration(
            color: const Color(0xff000F22),
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );
    }

    final visibleTimers = _allTimers
        .where((timer) => _displayedTimerIds.contains(timer.id))
        .take(_maxHomepageTimers)
        .toList();

    final showMoreButton = _allTimers.length >= _maxHomepageTimers;

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 10.0;
        final itemWidth = (constraints.maxWidth - spacing) / 2;

        return Wrap(
          alignment: WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.start,
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final timer in visibleTimers)
              TimerWidget(
                text: timer.name,
                time: _formatDurationLabel(timer.durationSeconds),
                color: timer.color,
                onTap: () => _openTimerMenu(timer),
                width: itemWidth,
                margin: EdgeInsets.zero,
              ),
            if (showMoreButton)
              MoreTimerButton(
                width: itemWidth,
                margin: EdgeInsets.zero,
                onTap: _showManageTimersModal,
              )
            else
              MoreTimerButton(
                width: itemWidth,
                margin: EdgeInsets.zero,
                label: 'Add Timer',
                onTap: _showAddTimerDialog,
              ),
          ],
        );
      },
    );
  }
}
