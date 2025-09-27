import 'dart:math';

import 'package:flutter/material.dart';

class SliderButtonParent extends StatefulWidget {
  const SliderButtonParent({super.key});

  @override
  State<SliderButtonParent> createState() => _SliderButtonState();
}

class _SliderButtonState extends State<SliderButtonParent> {
  double _dx = 0.0;

  @override
  Widget build(BuildContext context) {
    const double spacing = 8.0;
    const double knobSize = 40.0;
    final parentWidth = MediaQuery.of(context).size.width - (spacing * 2);
    final maxDx = parentWidth - knobSize - spacing;

    final progress = (_dx - spacing) / (maxDx - spacing);
    final iconAngle = progress * 180;
    final textOpacity = (1.0 - progress).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.all(spacing),
      child: GestureDetector(
        onHorizontalDragUpdate: (details) {
          setState(() {
            _dx += details.delta.dx;

            if (_dx < spacing) _dx = 0;
            if (_dx > maxDx - spacing) _dx = maxDx - spacing;
          });
        },
        onHorizontalDragEnd: (details) {
          final progress = (_dx - spacing) / (maxDx - spacing);
          if (progress <= 0.65) {
            setState(() => _dx = 0);
          } else {
            setState(() => _dx = maxDx - spacing);
          }
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: Colors.black,
          ),
          width: parentWidth,
          padding: EdgeInsets.symmetric(horizontal: spacing),
          height: 50,
          child: Stack(
            children: [
              Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: AnimatedOpacity(
                    duration: Duration(milliseconds: 50),
                    opacity: textOpacity,
                    child: Text(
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
                top: (50 - knobSize) / 2,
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
                    child: Icon(
                      Icons.keyboard_double_arrow_right,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
