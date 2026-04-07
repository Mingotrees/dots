import 'package:dots/src/features/homepage/presentation/widgets/more_timer_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/timer/bloc/timer_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_event.dart';
import 'package:dots/src/features/timer/timer_menu.dart';
import 'package:dots/src/routing/app_router.dart';
import 'package:flutter/cupertino.dart';

class MiniTimerContainer extends StatefulWidget {
  const MiniTimerContainer({super.key});

  @override
  _MiniTimerContainerState createState() => _MiniTimerContainerState();
}

class _MiniTimerContainerState extends State<MiniTimerContainer> {
  static const int _maxHomepageTimers = 5;

  final List<_HomepageTimer> _allTimers = [
    const _HomepageTimer(
      id: 'focus',
      name: 'Focus',
      durationSeconds: 1800,
      color: Colors.green,
    ),
  ];

  final Set<String> _displayedTimerIds = {'focus'};

  int _timerCounter = 1;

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
  void dispose() {
    // Defensive reset in case this widget is disposed while a modal flow is active.
    AppRouter.showNavbar.value = true;
    super.dispose();
  }

  void _openTimerMenu(_HomepageTimer timer) {
    final durationSeconds = timer.durationSeconds;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) =>
              TimerBloc()..add(TimerDurationChanged(durationSeconds)),
          child: const TimerMenu(),
        ),
      ),
    );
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
    final nameController = TextEditingController();
    var pickedDuration = const Duration(minutes: 30);
    var pickedColor =
        _timerColors[(_allTimers.length - 1) % _timerColors.length];

    final result = await showDialog<_AddTimerFormResult>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Timer'),
          content: SizedBox(
            width: 340,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Timer name'),
                  textInputAction: TextInputAction.done,
                ),
                const SizedBox(height: 12),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Duration (hr:min:sec)'),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 160,
                  child: CupertinoTimerPicker(
                    mode: CupertinoTimerPickerMode.hms,
                    initialTimerDuration: pickedDuration,
                    onTimerDurationChanged: (duration) {
                      setDialogState(() {
                        pickedDuration = duration;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 12),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Color'),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _timerColors.map((color) {
                    final isSelected = color == pickedColor;
                    return GestureDetector(
                      onTap: () {
                        setDialogState(() {
                          pickedColor = color;
                        });
                      },
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? Colors.black
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final name = nameController.text.trim();
                final seconds = pickedDuration.inSeconds;
                if (name.isEmpty || seconds <= 0) {
                  return;
                }
                Navigator.of(dialogContext).pop(
                  _AddTimerFormResult(
                    name: name,
                    durationSeconds: seconds,
                    color: pickedColor,
                  ),
                );
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (result == null) return;

    setState(() {
      final id = 'timer_${_timerCounter++}';
      _allTimers.add(
        _HomepageTimer(
          id: id,
          name: result.name,
          durationSeconds: result.durationSeconds,
          color: result.color,
        ),
      );

      if (_displayedTimerIds.length < _maxHomepageTimers) {
        _displayedTimerIds.add(id);
      }
    });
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
              return SafeArea(
                top: false,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.72,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Manage Timers',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Choose up to $_maxHomepageTimers timers for the homepage.',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: ListView.separated(
                            itemCount: _allTimers.length,
                            separatorBuilder: (_, __) =>
                                const Divider(color: Colors.white24, height: 1),
                            itemBuilder: (context, index) {
                              final timer = _allTimers[index];
                              final isSelected = _displayedTimerIds.contains(
                                timer.id,
                              );

                              return ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: CircleAvatar(
                                  radius: 8,
                                  backgroundColor: timer.color,
                                ),
                                title: Text(
                                  timer.name,
                                  style: const TextStyle(color: Colors.white),
                                ),
                                subtitle: Text(
                                  _formatDurationLabel(timer.durationSeconds),
                                  style: const TextStyle(color: Colors.white70),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(sheetContext).pop();
                                        _openTimerMenu(timer);
                                      },
                                      child: const Text('Run'),
                                    ),
                                    Checkbox(
                                      value: isSelected,
                                      onChanged: (checked) {
                                        setState(() {
                                          if (checked == true) {
                                            if (_displayedTimerIds.length <
                                                _maxHomepageTimers) {
                                              _displayedTimerIds.add(timer.id);
                                            }
                                          } else {
                                            _displayedTimerIds.remove(timer.id);
                                          }
                                        });
                                        setModalState(() {});
                                      },
                                      checkColor: Colors.black,
                                      activeColor: Colors.white,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () async {
                                  await _showAddTimerDialog();
                                  setModalState(() {});
                                },
                                child: const Text('Add Timer'),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: FilledButton(
                                onPressed: () =>
                                    Navigator.of(sheetContext).pop(),
                                child: const Text('Done'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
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

class _HomepageTimer {
  const _HomepageTimer({
    required this.id,
    required this.name,
    required this.durationSeconds,
    required this.color,
  });

  final String id;
  final String name;
  final int durationSeconds;
  final Color color;
}

class _AddTimerFormResult {
  const _AddTimerFormResult({
    required this.name,
    required this.durationSeconds,
    required this.color,
  });

  final String name;
  final int durationSeconds;
  final Color color;
}
