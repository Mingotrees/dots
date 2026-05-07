import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_event.dart';
import 'package:dots/src/features/timer/bloc/timer_state.dart';
import 'package:dots/src/features/homepage/presentation/widgets/add_timer_page.dart';
import 'package:dots/src/features/homepage/presentation/widgets/mini_timer_models.dart';
import 'timer_on.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/homepage/presentation/bloc/home_page_bloc.dart';
import 'package:dots/src/features/homepage/presentation/bloc/home_page_event.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class TimerMenu extends StatefulWidget {
  const TimerMenu({
    super.key,
    required this.timerId,
    required this.timerName,
    required this.timerColor,
    required this.timerDurationSeconds,
    required this.timerColors,
  });

  final String timerId;
  final String timerName;
  final Color timerColor;
  final int timerDurationSeconds;
  final List<Color> timerColors;

  @override
  State<TimerMenu> createState() => _TimerMenuState();
}

class _TimerMenuState extends State<TimerMenu> {
  late String _name;
  late Color _color;

  @override
  void initState() {
    super.initState();
    _name = widget.timerName;
    _color = widget.timerColor;
  }

  void _onEditPressed() async {
    final result = await Navigator.of(context).push<AddTimerFormResult>(
      MaterialPageRoute(
        builder: (_) => AddTimerPage(
          timerColors: widget.timerColors,
          defaultColor: _color,
          defaultName: _name,
          initialDuration: context.read<TimerBloc>().state.duration,
        ),
      ),
    );

    if (result != null && mounted) {
      setState(() {
        _name = result.name;
        _color = result.color;
      });
      context.read<TimerBloc>().add(TimerDurationChanged(result.durationSeconds));
      // Pop back with the edit result so the parent can persist changes
      Navigator.of(context).pop(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: AppGradientBackground(
          backgroundType: 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              BlocBuilder<TimerBloc, TimerState>(
                builder: (context, state) {
                  final hours = (state.duration ~/ 3600).toString().padLeft(2, '0');
                  final minutes = ((state.duration % 3600) ~/ 60).toString().padLeft(2, '0');
                  final seconds = (state.duration % 60).toString().padLeft(2, '0');
                  return FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '$hours:$minutes:$seconds',
                      style: GoogleFonts.leagueSpartan(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 90,
                      ),
                    ),
                  );
                },
              ),
              Gap(100),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      color: _color,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  Gap(16),
                  Text(
                    _name,
                    style: GoogleFonts.leagueSpartan(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight(300),
                    ),
                  ),
                ],
              ),
              Gap(33),
              GestureDetector(
                onTap: () async {
                  final plannedSeconds = context.read<TimerBloc>().state.duration;
                  context.read<TimerBloc>().add(TimerStarted());
                  final completed = await Navigator.of(context).push<bool>(
                    MaterialPageRoute(
                      builder: (ctx) => BlocProvider.value(
                        value: context.read<TimerBloc>(),
                        child: TimerOn(plannedSeconds: plannedSeconds),
                      ),
                    ),
                  );

                  if (completed == true && context.mounted) {
                    try {
                      context.read<HomePageBloc>().add(LoadStreakSummary());
                    } catch (_) {
                      // Timer may be opened outside HomePage; skip refresh in that case.
                    }
                  }
                },
                child: Container(
                  height: 240,
                  width: 240,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(0, 15, 34, 1),
                    borderRadius: BorderRadius.circular(120),
                  ),
                  child: Center(
                    child: Text(
                      'START',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight(800),
                      ),
                    ),
                  ),
                ),
              ),
              Gap(107),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: _onEditPressed,
                    child: _button('edit'),
                  ),
                  Gap(160),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: _button('done'),
                  ),
                ],
              ),
              Gap(36),
            ],
          ),
        ),
    );
  }
}

Widget _button(String text) {
  return Container(
    height: 47,
    width: 90,
    decoration: BoxDecoration(
      color: Color.fromRGBO(0, 0, 0, 0.5),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Center(
      child: Text(
        text,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontWeight: FontWeight(300),
          fontSize: 19,
        ),
      ),
    ),
  );
}
