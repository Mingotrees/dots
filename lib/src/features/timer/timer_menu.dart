import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_event.dart';
import 'package:dots/src/features/timer/bloc/timer_state.dart';
import 'timer_edit.dart';
import 'timer_on.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class TimerMenu extends StatelessWidget {
  const TimerMenu({super.key});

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
                  final minutes = (state.duration ~/ 60).toString().padLeft(
                    2,
                    '0',
                  );
                  final seconds = (state.duration % 60).toString().padLeft(
                    2,
                    '0',
                  );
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
              Gap(100),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  Gap(16),
                  Text(
                    'Study Sesh',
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
                onTap: () {
                  context.read<TimerBloc>().add(TimerStarted());
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (ctx) => BlocProvider.value(
                        value: context.read<TimerBloc>(),
                        child: const TimerOn(),
                      ),
                    ),
                  );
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
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (ctx) => BlocProvider.value(
                            value: context.read<TimerBloc>(),
                            child: TimerEdit(),
                          ),
                        ),
                      );
                    },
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
