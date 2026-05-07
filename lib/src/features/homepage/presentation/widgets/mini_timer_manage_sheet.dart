import 'package:dots/src/features/homepage/presentation/widgets/mini_timer_models.dart';
import 'package:flutter/material.dart';

class MiniTimerManageSheet extends StatefulWidget {
  const MiniTimerManageSheet({
    super.key,
    required this.maxHomepageTimers,
    required this.timers,
    required this.displayedTimerIds,
    required this.formatDurationLabel,
    required this.onRunPressed,
    required this.onSetDefaultPressed,
    required this.onToggleDisplayed,
    required this.onAddTimerPressed,
    required this.onDonePressed,
  });

  final int maxHomepageTimers;
  final List<HomepageTimerItem> timers;
  final Set<String> displayedTimerIds;
  final String Function(int) formatDurationLabel;
  final void Function(HomepageTimerItem timer) onRunPressed;
  final Future<void> Function(HomepageTimerItem timer) onSetDefaultPressed;
  final void Function(String timerId, bool checked) onToggleDisplayed;
  final Future<void> Function() onAddTimerPressed;
  final VoidCallback onDonePressed;

  @override
  State<MiniTimerManageSheet> createState() => _MiniTimerManageSheetState();
}

class _MiniTimerManageSheetState extends State<MiniTimerManageSheet> {
  @override
  Widget build(BuildContext context) {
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
                'Choose up to ${widget.maxHomepageTimers} timers for the homepage.',
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: widget.timers.length,
                  separatorBuilder: (_, _) =>
                      const Divider(color: Colors.white24, height: 1),
                  itemBuilder: (context, index) {
                    final timer = widget.timers[index];
                    final isSelected = widget.displayedTimerIds.contains(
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
                        widget.formatDurationLabel(timer.durationSeconds),
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextButton(
                            onPressed: () => widget.onRunPressed(timer),
                            child: const Text('Run'),
                          ),
                          IconButton(
                            tooltip: timer.isDefault
                                ? 'Default timer'
                                : 'Set as default',
                            onPressed: timer.isDefault
                                ? null
                                : () async {
                                    await widget.onSetDefaultPressed(timer);
                                    setState(() {});
                                  },
                            icon: Icon(
                              timer.isDefault ? Icons.star : Icons.star_border,
                              color: timer.isDefault
                                  ? Colors.amber
                                  : Colors.white70,
                            ),
                          ),
                          Checkbox(
                            value: isSelected,
                            onChanged: (checked) {
                              widget.onToggleDisplayed(
                                timer.id,
                                checked == true,
                              );
                              setState(() {});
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
                        await widget.onAddTimerPressed();
                        setState(() {});
                      },
                      child: const Text('Add Timer'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: widget.onDonePressed,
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
  }
}
