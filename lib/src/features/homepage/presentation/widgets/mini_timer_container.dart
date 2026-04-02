
import 'package:dots/src/features/homepage/presentation/widgets/more_timer_button.dart';
import 'package:flutter/material.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';


class MiniTimerContainer extends StatefulWidget {
  const MiniTimerContainer({ super.key });

  @override
  _MiniTimerContainerState createState() => _MiniTimerContainerState();

}

class _MiniTimerContainerState extends State<MiniTimerContainer> {
  final List<String> items = ['Study Sesh', 'Exercise', 'Meditate', 'Walk Around', 'Scale Practice'];
  final List<int> time = [1,2,3,4,5]; 

  @override
  Widget build(BuildContext context) {
    return Wrap(
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.start,
        children: [
          for(int i = 0; i < 5; i++)
          TimerWidget(text: items[i], time: "${time[i]}hr30min", color: Colors.green),
          MoreTimerButton(),

        ],
    );
  }
}