import 'dart:math';
import 'package:flutter/material.dart';

class SliderButton extends StatefulWidget {
  const SliderButton({super.key});
  @override
  State<SliderButton> createState() => _SliderButtonState();
}

class _SliderButtonState extends State<SliderButton> {
  double _dx = 0.0;
  double _startDragX = 0.0;
  double _startKnobX = 0.0;

  @override
  Widget build(BuildContext context) {
    const double spacing = 8.0;
    const double knobSize = 40.0;
    const double gesturePadding = 16.0;

    final parentWidth = MediaQuery.of(context).size.width - (spacing * 2);
    final maxDx = parentWidth - knobSize - gesturePadding / 2;
    final progress = (_dx - spacing) / (maxDx - spacing);
    final iconAngle = progress * 180;
    final textOpacity = (1.0 - progress).clamp(0.0, 1.0);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: Colors.black,
      ),
      width: parentWidth,
      height: 50,
      child: Stack(
        children: [
          Positioned.fill(
            child: Align(
              alignment: Alignment.center,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 50),
                opacity: textOpacity,
                child: const Text(
                  "Slide to book FD",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 50),
            curve: Curves.easeOut,
            left: _dx,
            top: (50 - knobSize - gesturePadding) / 2,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onHorizontalDragStart: (details) {
                _startDragX = details.globalPosition.dx;
                _startKnobX = _dx;
              },
              onHorizontalDragUpdate: (details) {
                setState(() {
                  final totalDragDistance =
                      details.globalPosition.dx - _startDragX;

                  _dx = (_startKnobX + totalDragDistance * 1.1);

                  if (_dx < spacing) _dx = 0;

                  if (_dx > maxDx - spacing) _dx = maxDx - spacing;
                });
              },
              onHorizontalDragEnd: (details) {
                final progress = (_dx) / maxDx;

                if (progress <= 0.65) {
                  setState(() => _dx = 0);
                } else {
                  setState(() => _dx = maxDx - spacing);
                }
              },
              child: Container(
                width: knobSize + gesturePadding,
                height: knobSize + gesturePadding,
                child: Center(
                  child: Container(
                    width: knobSize,
                    height: knobSize,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Colors.white,
                    ),
                    alignment: Alignment.center,
                    child: Transform.rotate(
                      angle: iconAngle * (pi / 180),
                      child: const Icon(
                        Icons.keyboard_double_arrow_right,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
