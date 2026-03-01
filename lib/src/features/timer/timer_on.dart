import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_event.dart';
import 'package:dots/src/features/timer/bloc/timer_state.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';

class TimerOn extends StatelessWidget {
  const TimerOn({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TimerBloc, TimerState>(
      listenWhen: (previous, current) => current.status == TimerStatus.completed,
      listener: (context, state) {
        Navigator.of(context).pop();
      },
      child: Scaffold(
        body: AppGradientBackground(
          backgroundType: 4,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onLongPress: () {
              context.read<TimerBloc>().add(TimerStopped());
              Navigator.of(context).pop();
            },
            child: SizedBox.expand(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Gap(10),
                  BlocBuilder<TimerBloc, TimerState>(
                    builder: (context, state) {
                      final minutes = (state.duration ~/ 60).toString().padLeft(2, '0');
                      final seconds = (state.duration % 60).toString().padLeft(2, '0');
                      return Text(
                        '$minutes:$seconds',
                        style: GoogleFonts.leagueSpartan(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 114,
                        ),
                      );
                    },
                  ),
                  Gap(10),
                  Text(
                    'hold to stop',
                    style: GoogleFonts.inter(
                      color: Color.fromRGBO(255, 255, 255, 0.6),
                      fontWeight: FontWeight.w300,
                      fontSize: 19,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
