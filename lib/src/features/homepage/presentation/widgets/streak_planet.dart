import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:dots/src/features/homepage/presentation/widgets/streak_panel_theme.dart';

class StreakPlanet extends StatefulWidget {
  final int streakDays;
  final double width;
  final double height;

  const StreakPlanet({
    super.key,
    required this.streakDays,
    this.width = 250,
    this.height = 250,
  });

  @override
  State<StreakPlanet> createState() => _StreakPlanetState();
}

class _StreakPlanetState extends State<StreakPlanet>
    with TickerProviderStateMixin {
  static const _blinkFrameDuration = Duration(milliseconds: 90);
  static const _blinkPause = Duration(seconds: 10);
  static const _normalFrameCount = 12;
  static const _twirlFrameCount = 21;
  late AnimationController _controller;
  late AnimationController _floatController;
  late Animation<double> _floatOffset;
  Timer? _timer;
  bool _isBlinking = false;
  int _currentFrameIndex = 0;
  int _normalCycleCount = 0;
  bool _isTwirlCycle = false;
  List<Uint8List> _normalFrames = <Uint8List>[];
  List<Uint8List> _twirlFrames = <Uint8List>[];
  bool _framesReady = false;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat(reverse: true);
    _floatOffset = Tween<double>(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOutSine),
    );
    _initController();
    _loadFrames();
  }

  void _initController() {
    _currentFrameIndex = 0;
    _controller = AnimationController(
      duration: const Duration(milliseconds: 0),
      vsync: this,
    );
    
    _controller.addListener(_updateFrame);
    _startBlinkCycle();
  }

  @override
  void didUpdateWidget(StreakPlanet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.streakDays != widget.streakDays) {
      _controller.dispose();
      _timer?.cancel();
      _timer = null;
      _framesReady = false;
      _normalFrames = <Uint8List>[];
      _twirlFrames = <Uint8List>[];
      _normalCycleCount = 0;
      _isTwirlCycle = false;
      _initController();
      _loadFrames();
    }
  }

  void _updateFrame() {
    if (!_isBlinking) {
      return;
    }
    final frames = _activeFrames;
    if (frames.isEmpty) return;
    final frameCount = frames.length;
    final newIndex =
      (_controller.value * frameCount).floor().clamp(0, frameCount - 1);
    
    if (newIndex != _currentFrameIndex) {
      setState(() => _currentFrameIndex = newIndex);
    }
  }

  int _getFrameCount(int streakDays) {
    return _normalFrameCount;
  }

  int _getTwirlFrameCount(int streakDays) {
    return streakDays >= 100 ? _twirlFrameCount : 0;
  }

  Future<void> _loadFrames() async {
    final frameCount = _getFrameCount(widget.streakDays);
    final frames = <Uint8List>[];

    for (var i = 1; i <= frameCount; i++) {
      final framePath = _getAnimationPath(
        widget.streakDays,
        frameNum: i,
        isTwirl: false,
      );
      final data = await rootBundle.load(framePath);
      frames.add(data.buffer.asUint8List());
    }

    final twirlCount = _getTwirlFrameCount(widget.streakDays);
    final twirlFrames = <Uint8List>[];
    for (var i = 1; i <= twirlCount; i++) {
      final framePath = _getAnimationPath(
        widget.streakDays,
        frameNum: i,
        isTwirl: true,
      );
      final data = await rootBundle.load(framePath);
      twirlFrames.add(data.buffer.asUint8List());
    }

    if (!mounted) return;
    setState(() {
      _normalFrames = frames;
      _twirlFrames = twirlFrames;
      _framesReady = true;
    });
  }

  List<Uint8List> get _activeFrames {
    if (_isTwirlCycle && _twirlFrames.isNotEmpty) {
      return _twirlFrames;
    }
    return _normalFrames;
  }

  void _prepareCycle() {
    final frameCount = _activeFrames.length;
    if (frameCount == 0) return;
    _controller.duration = Duration(
      milliseconds: _blinkFrameDuration.inMilliseconds * frameCount,
    );
  }

  void _startBlinkCycle() {
    if (_getFrameCount(widget.streakDays) <= 1) {
      _isBlinking = false;
      return;
    }

    _timer?.cancel();
    _timer = Timer(_blinkPause, _runBlinkSequence);
  }

  void _runBlinkSequence() async {
    if (!mounted) return;

    _isBlinking = true;
    _prepareCycle();
    await _controller.forward(from: 0.0);

    if (!mounted) return;
    _isBlinking = false;
    if (_currentFrameIndex != 0) {
      setState(() => _currentFrameIndex = 0);
    }

    if (_isTwirlCycle) {
      _isTwirlCycle = false;
    } else if (widget.streakDays >= 100 && _twirlFrames.isNotEmpty) {
      _normalCycleCount += 1;
      if (_normalCycleCount >= 3) {
        _normalCycleCount = 0;
        _isTwirlCycle = true;
      }
    }
    _timer = Timer(_blinkPause, _runBlinkSequence);
  }

  String _getAnimationPath(
    int streakDays, {
    int? frameNum,
    required bool isTwirl,
  }) {
    final resolvedFrame = frameNum ?? (_currentFrameIndex + 1);
    
    if (streakDays >= 90) {
      if (isTwirl) {
        return 'assets/homepage/streak90_inf/twirl/frame_$resolvedFrame.svg';
      }
      return 'assets/homepage/streak90_inf/normal/frame_$resolvedFrame.svg';
    } else if (streakDays >= 60) {
      return 'assets/homepage/streak60-90/frame_$resolvedFrame.svg';
    } else if (streakDays >= 30) {
      return 'assets/homepage/streak30-60/frame_$resolvedFrame.svg';
    } else {
      return 'assets/homepage/streak1-30/frame_$resolvedFrame.svg';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _floatController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final placeholder = Skeletonizer(
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: streakPanelCellEmpty.withOpacity(0.35),
          borderRadius: BorderRadius.circular(widget.width / 2),
        ),
      ),
    );

    return AnimatedBuilder(
      animation: _floatOffset,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, _floatOffset.value),
        child: child,
      ),
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: !_framesReady
            ? placeholder
            : FittedBox(
                fit: BoxFit.cover,
                child: RepaintBoundary(
                  child: SvgPicture.memory(
                    _activeFrames[_currentFrameIndex],
                    placeholderBuilder: (_) => placeholder,
                  ),
                ),
              ),
      ),
    );
  }
}