import 'package:dots/src/features/homepage/presentation/widgets/more_timer_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/timer/bloc/timer_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_event.dart';
import 'package:dots/src/features/timer/timer_menu.dart';

class MiniTimerContainer extends StatefulWidget {
  const MiniTimerContainer({super.key});

  @override
  _MiniTimerContainerState createState() => _MiniTimerContainerState();
}

class _MiniTimerContainerState extends State<MiniTimerContainer> {
  final List<String> items = [
    'Study Sesh',
    'Exercise',
    'Meditate',
    'Walk Around',
    'Scale Practice',
  ];
  final List<int> time = [1, 2, 3, 4, 5];

  void _openTimerMenu(int hoursPart) {
    final durationSeconds = ((hoursPart * 60) + 30) * 60;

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

  @override
  Widget build(BuildContext context) {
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
            for (int i = 0; i < 5; i++)
              TimerWidget(
                text: items[i],
                time: "${time[i]}hr30min",
                color: Colors.green,
                onTap: () => _openTimerMenu(time[i]),
                width: itemWidth,
                margin: EdgeInsets.zero,
              ),
            MoreTimerButton(width: itemWidth, margin: EdgeInsets.zero),
          ],
        );
      },
    );
  }
}
