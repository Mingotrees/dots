import 'package:dots/src/features/homepage/homepage.dart';
import 'package:flutter/widgets.dart';

class MiniTimerContainer extends StatefulWidget {
  const MiniTimerContainer({ super.key });

  @override
  _MiniTimerContainerState createState() => _MiniTimerContainerState();
}

class _MiniTimerContainerState extends State<MiniTimerContainer> {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.start,
      children: [
        MiniTimer(),
      ],
    );
  }
}