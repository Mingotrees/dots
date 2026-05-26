import 'package:dots/src/features/homepage/presentation/widgets/mini_timer_models.dart';
import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Full-page timer creation screen that matches the Figma design.
///
/// Replaces the old `MiniTimerAddDialog` modal. When the user presses "finish",
/// this page pops with an [AddTimerFormResult]. Pressing "done" pops with null.
class AddTimerPage extends StatefulWidget {
  const AddTimerPage({
    super.key,
    required this.timerColors,
    required this.defaultColor,
    required this.defaultName,
    this.initialDuration = 0,
  });

  final List<Color> timerColors;
  final Color defaultColor;
  final String defaultName;
  final int initialDuration;

  @override
  State<AddTimerPage> createState() => _AddTimerPageState();
}

class _AddTimerPageState extends State<AddTimerPage> {
  late String _title;
  late Color _dotColor;

  // Duration stored as total seconds (hours * 3600 + minutes * 60 + seconds).
  int _duration = 0;

  final _hoursController = TextEditingController();
  final _minutesController = TextEditingController();
  final _secondsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _title = widget.defaultName;
    _dotColor = widget.defaultColor;
    _duration = widget.initialDuration < 60 ? 60 : widget.initialDuration;
  }

  @override
  void dispose() {
    _hoursController.dispose();
    _minutesController.dispose();
    _secondsController.dispose();
    super.dispose();
  }

  // ───────────── dialog: type time directly ─────────────

  void _showTimeInputDialog() {
    _hoursController.text = _displayHours.toString().padLeft(2, '0');
    _minutesController.text = _displayMinutes.toString().padLeft(2, '0');
    _secondsController.text = _displaySeconds.toString().padLeft(2, '0');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color.fromRGBO(4, 35, 85, 1),
          title: Text('Set Time',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 18)),
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _timeField(_hoursController, 'HH'),
              _colonText(),
              _timeField(_minutesController, 'MM'),
              _colonText(),
              _timeField(_secondsController, 'SS'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text('Cancel', style: TextStyle(color: Colors.white54)),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(0, 48, 126, 1)),
              onPressed: () {
                final h = int.tryParse(_hoursController.text) ?? 0;
                final m = int.tryParse(_minutesController.text) ?? 0;
                final s = int.tryParse(_secondsController.text) ?? 0;
                setState(() {
                  _duration = h.clamp(0, 99) * 3600 + m.clamp(0, 59) * 60 + s.clamp(0, 59);
                  if (_duration < 60) _duration = 60;
                });
                Navigator.of(ctx).pop();
              },
              child: Text('Set'),
            ),
          ],
        );
      },
    );
  }

  Widget _timeField(TextEditingController ctrl, String hint) {
    return SizedBox(
      width: 56,
      child: TextField(
        controller: ctrl,
        keyboardType: TextInputType.number,
        maxLength: 2,
        textAlign: TextAlign.center,
        style: GoogleFonts.leagueSpartan(
            color: Colors.white, fontSize: 30, fontWeight: FontWeight.w700),
        decoration: InputDecoration(
          counterText: '',
          hintText: hint,
          hintStyle: TextStyle(color: Colors.white24),
          enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white24)),
          focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white)),
        ),
      ),
    );
  }

  Widget _colonText() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(':',
          style: GoogleFonts.leagueSpartan(
              color: Colors.white, fontSize: 30, fontWeight: FontWeight.w700)),
    );
  }

  // ───────────────────────── helpers ─────────────────────────

  int get _displayHours => _duration ~/ 3600;
  int get _displayMinutes => (_duration % 3600) ~/ 60;
  int get _displaySeconds => _duration % 60;

  Future<void> _confirmExit() async {
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color.fromRGBO(4, 35, 85, 1),
          title: Text(
            'Exit timer?',
            style: GoogleFonts.inter(color: Colors.white, fontSize: 18),
          ),
          content: Text(
            'Are you sure you want to exit?',
            style: GoogleFonts.inter(color: Colors.white70, fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color.fromRGBO(0, 48, 126, 1),
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Exit'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;
    if (shouldExit == true) {
      Navigator.of(context).pop();
    }
  }

  // ───────────── bottom sheet: edit name ─────────────

  void _showEditNameSheet() {
    final controller = TextEditingController(text: _title);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (_, setSheetState) {
            return AnimatedPadding(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
              ),
              child: DraggableScrollableSheet(
                expand: false,
                initialChildSize: 0.25,
                minChildSize: 0.15,
                maxChildSize: 0.8,
                builder: (_, scrollController) {
                  return Container(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    decoration: const BoxDecoration(
                      color: Color.fromRGBO(4, 35, 85, 1),
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(40)),
                    ),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Column(
                        children: [
                          // Drag handle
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
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              // Color dot (tapping opens color picker)
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(sheetCtx).pop();
                                  _showColorPickerSheet();
                                },
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: _dotColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Name text field
                              Expanded(
                                child: TextField(
                                  controller: controller,
                                  autofocus: true,
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Timer name',
                                    hintStyle:
                                        const TextStyle(color: Colors.white38),
                                    enabledBorder: const UnderlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Colors.white24),
                                    ),
                                    focusedBorder: const UnderlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Colors.white),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 8,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Checkmark button
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _title = controller.text.trim().isEmpty
                                        ? widget.defaultName
                                        : controller.text.trim();
                                  });
                                  Navigator.of(sheetCtx).pop();
                                },
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: const Color.fromRGBO(0, 48, 126, 1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  // ───────────── bottom sheet: color picker ─────────────

  void _showColorPickerSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (_, setSheetState) {
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.35,
              minChildSize: 0.2,
              maxChildSize: 0.6,
              builder: (_, scrollController) {
                return Container(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(4, 35, 85, 1),
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(40)),
                  ),
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      children: [
                        // Drag handle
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
                        const SizedBox(height: 20),
                        // Color grid
                        _buildColorGrid(setSheetState, sheetCtx),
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

  Widget _buildColorGrid(StateSetter setSheetState, BuildContext sheetCtx) {
    // Extended palette matching the Figma design (4 columns × 4 rows)
    final colors = [
      Colors.red,
      Colors.deepOrange,
      Colors.orange,
      Colors.amber,
      Colors.yellow,
      Colors.lightGreen,
      Colors.green,
      Colors.teal,
      Colors.cyan,
      Colors.lightBlue,
      Colors.blue,
      Colors.indigo,
      Colors.purple,
      Colors.deepPurple,
      Colors.pink,
      const Color(0xFFE91E63), // hot pink
    ];

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: colors.map((c) {
        final isSelected = c == _dotColor;
        return GestureDetector(
          onTap: () {
            setState(() {
              _dotColor = c;
            });
            setSheetState(() {});
            Navigator.of(sheetCtx).pop();
          },
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: c,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: c.withValues(alpha: 0.6),
                        blurRadius: 10,
                        spreadRadius: 2,
                      )
                    ]
                  : null,
            ),
          ),
        );
      }).toList(),
    );
  }

  // ───────────────────────── build ─────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            child: Column(
              children: [
                // Header
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, top: 4),
                    child: Text(
                      'TIMER',
                      style: GoogleFonts.inter(
                        color: Colors.white54,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
                const Gap(60),

                // ── Chevrons UP ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => setState(() {
                        _duration = (_duration + 3600).clamp(60, 359999);
                      }),
                      child: const Icon(LucideIcons.chevronUp,
                          color: Colors.white, size: 44),
                    ),
                    const Gap(50),
                    GestureDetector(
                      onTap: () => setState(() {
                        _duration = (_duration + 60).clamp(60, 359999);
                      }),
                      child: const Icon(LucideIcons.chevronUp,
                          color: Colors.white, size: 44),
                    ),
                    const Gap(50),
                    GestureDetector(
                      onTap: () => setState(() {
                        _duration = (_duration + 1).clamp(60, 359999);
                      }),
                      child: const Icon(LucideIcons.chevronUp,
                          color: Colors.white, size: 44),
                    ),
                  ],
                ),

                // ── Time display (tap to type) ──
                GestureDetector(
                  onTap: _showTimeInputDialog,
                  child: Container(
                    width: 340,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(0, 0, 0, 0.3),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 7, 16, 3),
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '${_displayHours.toString().padLeft(2, '0')}:${_displayMinutes.toString().padLeft(2, '0')}:${_displaySeconds.toString().padLeft(2, '0')}',
                            style: GoogleFonts.leagueSpartan(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 80,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Chevrons DOWN ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => setState(() {
                        _duration = (_duration - 3600).clamp(60, 359999);
                      }),
                      child: const Icon(LucideIcons.chevronDown,
                          color: Colors.white, size: 44),
                    ),
                    const Gap(50),
                    GestureDetector(
                      onTap: () => setState(() {
                        _duration = (_duration - 60).clamp(60, 359999);
                      }),
                      child: const Icon(LucideIcons.chevronDown,
                          color: Colors.white, size: 44),
                    ),
                    const Gap(50),
                    GestureDetector(
                      onTap: () => setState(() {
                        _duration = (_duration - 1).clamp(60, 359999);
                      }),
                      child: const Icon(LucideIcons.chevronDown,
                          color: Colors.white, size: 44),
                    ),
                  ],
                ),

                const Gap(34),

                // ── Timer name with colored dot ──
                GestureDetector(
                  onTap: _showEditNameSheet,
                  child: Container(
                    width: 220,
                    height: 50,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Colors.white, width: 1),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: _showColorPickerSheet,
                          child: Container(
                            height: 15,
                            width: 15,
                            decoration: BoxDecoration(
                              color: _dotColor,
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        const Gap(16),
                        Flexible(
                          child: Text(
                            _title,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 27,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const Gap(58),

                // ── Action buttons ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (_duration <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Set a duration before saving.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          return;
                        }
                        Navigator.of(context).pop(
                          AddTimerFormResult(
                            name: _title,
                            durationSeconds: _duration,
                            color: _dotColor,
                          ),
                        );
                      },
                      child: _actionButton('finish',
                          const Color.fromRGBO(0, 48, 126, 1)),
                    ),
                    const Gap(160),
                    GestureDetector(
                      onTap: _confirmExit,
                      child: _actionButton(
                          'done', const Color.fromRGBO(0, 0, 0, 0.5)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _actionButton(String text, Color color) {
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
            fontWeight: FontWeight.w300,
            fontSize: 17,
          ),
        ),
      ),
    );
  }
}
