import 'package:flutter/material.dart';

import '../../domain/entities/streak_day.dart';

const streakPanelBg = Color(0xff000F22);
const streakPanelCellEmpty = Color(0xFF162030);
const streakPanelTextPrimary = Colors.white;
const streakPanelTextMuted = Color(0xFF607A92);
const streakPanelAccent = Color(0xFF7EC8E3);

const streakPanelGridColumns = 7;
const streakPanelGridSpacing = 5.0;
const streakPanelCellRadius = 5.0;

const streakPanelCategoryColors = <TimerCategory, Color>{
  TimerCategory.deepWork: Color(0xFF7EC8E3),
  TimerCategory.shallowWork: Color(0xFFFFC107),
  TimerCategory.breakTime: Color(0xFF4CAF50),
  TimerCategory.exercise: Color(0xFFEF5350),
};

Color streakPanelCellColor(double intensity) =>
    Color.lerp(streakPanelCellEmpty, streakPanelAccent, intensity)!;
