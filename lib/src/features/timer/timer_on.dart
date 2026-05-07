import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/features/homepage/domain/usecases/record_active_session.dart';
import 'package:dots/src/features/timer/bloc/timer_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_event.dart';
import 'package:dots/src/features/timer/bloc/timer_state.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';

class TimerOn extends StatelessWidget {
  final int plannedSeconds;

  const TimerOn({super.key, required this.plannedSeconds});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TimerBloc, TimerState>(
      listenWhen: (previous, current) => current.status == TimerStatus.completed,
      listener: (context, state) async {
        final uid = fb.FirebaseAuth.instance.currentUser?.uid;
        if (uid != null) {
          final focusMinutes = max(1, (plannedSeconds / 60).round());
          await context.read<RecordActiveSession>()(
            userId: uid,
            activeDate: DateTime.now(),
            focusMinutes: focusMinutes,
          );
        }

        if (context.mounted) {
          Navigator.of(context).pop(true);
        }
      },
      child: Scaffold(
        body: AppGradientBackground(
          backgroundType: 4,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onLongPress: () {
              context.read<TimerBloc>().add(TimerStopped());
              Navigator.of(context).pop(false);
            },
            child: SizedBox.expand(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Gap(10),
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
