import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_bloc.dart';
import 'package:dots/src/features/timer/bloc/timer_event.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class TimerEdit extends StatefulWidget {
  const TimerEdit({super.key});

  @override
  _TimerEditState createState() => _TimerEditState();
}

class _TimerEditState extends State<TimerEdit> {
  String _title = 'Study Sesh';
  Color _dotColor = Colors.green;
  int _duration = 1500;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    try {
      _duration = context.read<TimerBloc>().state.duration;
      if (_duration < 60) _duration = 60;
    } catch (_) {
      _duration = 1500;
    }
  }

  void _showEditBottomSheet() {
    final TextEditingController controller = TextEditingController(text: _title);
    Color tempColor = _dotColor;
    final colors = [
      Colors.green,
      Colors.red,
      Colors.blue,
      Colors.orange,
      Colors.purple,
      Colors.yellow,
      Colors.teal,
      Colors.pink,
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (_, setSheetState) {
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.36,
              minChildSize: 0.2,
              maxChildSize: 0.8,
              builder: (_, controllerScroll) {
                return Container(
                  padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(sheetContext).viewInsets.bottom + 20),
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(4, 35, 85, 1),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                  ),
                  child: SingleChildScrollView(
                    controller: controllerScroll,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        SizedBox(height: 12),
                        TextField(
                          controller: controller,
                          style: GoogleFonts.inter(color: Colors.white, fontSize: 18),
                          decoration: InputDecoration(
                            hintText: 'Timer name',
                            hintStyle: TextStyle(color: Colors.white38),
                            filled: true,
                            fillColor: Colors.white10,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                        ),
                        SizedBox(height: 16),
                        Text('Choose color', style: GoogleFonts.inter(color: Colors.white, fontSize: 14)),
                        SizedBox(height: 10),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: colors.map((c) {
                            final isSelected = c == tempColor;
                            return GestureDetector(
                              onTap: () {
                                setSheetState(() {
                                  tempColor = c;
                                });
                              },
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: c,
                                  shape: BoxShape.circle,
                                  border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () => Navigator.of(sheetContext).pop(),
                              child: Text('Cancel', style: TextStyle(color: Colors.white70)),
                            ),
                            SizedBox(width: 8),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: Color.fromRGBO(0, 48, 126, 1)),
                              onPressed: () {
                                setState(() {
                                  _title = controller.text.trim().isEmpty ? 'Study Sesh' : controller.text.trim();
                                  _dotColor = tempColor;
                                });
                                Navigator.of(sheetContext).pop();
                              },
                              child: Text('Save'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            children: [
              Gap(100),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _duration = (_duration + 60).clamp(60, 99999);
                      });
                    },
                    child: Icon(LucideIcons.chevronUp, color: Colors.white, size: 60),
                  ),
                  Gap(90),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _duration = (_duration + 1).clamp(60, 99999);
                      });
                    },
                    child: Icon(LucideIcons.chevronUp, color: Colors.white, size: 60),
                  ),
                ],
              ),
              Container(
                width: 300,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(0, 0, 0, 0.3),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 7, 20, 3),
                  child: Center(
                    child: Text(
                      '${(_duration ~/ 60).toString().padLeft(2, '0')}:${(_duration % 60).toString().padLeft(2, '0')}',
                      style: GoogleFonts.leagueSpartan(
                        color: Colors.white,
                        fontWeight: FontWeight(700),
                        fontSize: 95,
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _duration = (_duration - 60).clamp(60, 99999);
                      });
                    },
                    child: Icon(LucideIcons.chevronDown, color: Colors.white, size: 60),
                  ),
                  Gap(90),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _duration = (_duration - 1).clamp(60, 99999);
                      });
                    },
                    child: Icon(LucideIcons.chevronDown, color: Colors.white, size: 60),
                  ),
                ],
              ),
              Gap(34),
              Center(
                child: Container(
                  width: 185,
                  height: 50,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.white, width: 1),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 15,
                        width: 15,
                        decoration: BoxDecoration(
                          color: _dotColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      Gap(16),
                      GestureDetector(
                        onTap: _showEditBottomSheet,
                        child: Container(
                          decoration: BoxDecoration(),
                          child: Text(
                            _title,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 27,
                              fontWeight: FontWeight(400),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Gap(58),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.read<TimerBloc>().add(TimerDurationChanged(_duration));
                      Navigator.of(context).pop();
                    },
                    child: _button('finish', Color.fromRGBO(0, 48, 126, 1)),
                  ),
                  Gap(160),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: _button('done', Color.fromRGBO(0, 0, 0, 0.5)),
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

Widget _button(String text, Color color) {
  return Container(
    height: 47,
    width: 90,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Center(
      child: Text(
        text,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontWeight: FontWeight(300),
          fontSize: 17,
        ),
      ),
    ),
  );
}
