import 'dart:math';

import 'package:flutter/material.dart';

class CanvasAnimation extends StatefulWidget {
  const CanvasAnimation({super.key});

  @override
  State<CanvasAnimation> createState() => _CanvasAnimationState();
}

class _CanvasAnimationState extends State<CanvasAnimation>
    with TickerProviderStateMixin {
  late AnimationController lineController;
  late AnimationController circleController;
  late List<Animation<double>> lineAnimation;
  late List<Animation<double>> circleAnimations;

  double height = 400;
  double width = 400;
  late List<AnimationOffset> lines;
  int lineLength = 34;
  int circleCount = 9;

  @override
  void initState() {
    super.initState();

    lines = [
      AnimationOffset(Offset(0, 0), Offset(0, height)),
      AnimationOffset(Offset(0, height), Offset(width, height)),
      AnimationOffset(Offset(width, height), Offset(width, 0)),
      AnimationOffset(Offset(width, 0), Offset(0, 0)),
      AnimationOffset(Offset(0, 0), Offset(width, height)),
      AnimationOffset(Offset(width, 0), Offset(0, height)),
      AnimationOffset(Offset(0, height / 2), Offset(width, height / 2)),
      AnimationOffset(Offset(width / 2, height), Offset(width / 2, 0)),
      AnimationOffset(Offset(width / 2, 0), Offset(width, height / 2)),
      AnimationOffset(Offset(width, height / 2), Offset(width / 2, height)),
      AnimationOffset(Offset(width / 2, height), Offset(0, height / 2)),
      AnimationOffset(Offset(0, height / 2), Offset(width / 2, 0)),
      // ------------ New Start
      AnimationOffset(Offset(width / 4, height / 2), Offset(0, height / 4)),
      AnimationOffset(Offset(0, height / 4), Offset(height / 4, 0)),
      AnimationOffset(Offset(height / 4, 0), Offset(width / 2, height / 4)),
      AnimationOffset(
        Offset(width / 2, height / 4),
        Offset(width / 4, height / 2),
      ),
      AnimationOffset(Offset(width / 4, height / 2), Offset(0, height * 3 / 4)),
      AnimationOffset(Offset(0, height * 3 / 4), Offset(width / 4, height)),
      AnimationOffset(
        Offset(width / 4, height),
        Offset(width / 2, height * 3 / 4),
      ),
      AnimationOffset(
        Offset(width / 2, height * 3 / 4),
        Offset(width / 4, height / 2),
      ),
      AnimationOffset(
        Offset(width * 3 / 4, height / 2),
        Offset(width / 2, height / 4),
      ),
      AnimationOffset(Offset(width / 2, height / 4), Offset(width * 3 / 4, 0)),
      AnimationOffset(Offset(width * 3 / 4, 0), Offset(width, height / 4)),
      AnimationOffset(
        Offset(width, height / 4),
        Offset(width * 3 / 4, height / 2),
      ),
      AnimationOffset(
        Offset(width * 3 / 4, height / 2),
        Offset(width / 2, height * 3 / 4),
      ),
      AnimationOffset(
        Offset(width / 2, height * 3 / 4),
        Offset(width * 3 / 4, height),
      ),
      AnimationOffset(
        Offset(width * 3 / 4, height),
        Offset(width, height * 3 / 4),
      ),
      AnimationOffset(
        Offset(width, height * 3 / 4),
        Offset(width * 3 / 4, height / 2),
      ),
      // ------------ New End
      AnimationOffset(Offset(0, height / 4), Offset(width / 2, height / 4)),
      AnimationOffset(Offset(width / 2, height / 4), Offset(width, height / 4)),
      AnimationOffset(Offset(width / 4, 0), Offset(width / 4, height)),
      AnimationOffset(Offset(0, height * 3 / 4), Offset(width, height * 3 / 4)),
      AnimationOffset(Offset(width * 3 / 4, 0), Offset(width * 3 / 4, height)),
    ];

    lineController = AnimationController(
      vsync: this,
      duration: Duration(seconds: lineLength),
    );

    circleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    );

    double segment = 1.0 / lineLength;
    lineAnimation = List.generate(lineLength, (index) {
      final start = index * segment;
      final end = start + segment;
      return CurvedAnimation(
        parent: lineController,
        curve: Interval(start, end, curve: Curves.linear),
      );
    });

    // Circle animations
    double circleSegment = 1.0 / circleCount;
    circleAnimations = List.generate(circleCount, (index) {
      final start = index * circleSegment;
      final end = start + circleSegment;
      return Tween<double>(begin: 0, end: 2 * pi).animate(
        CurvedAnimation(
          parent: circleController,
          curve: Interval(start, end, curve: Curves.easeInOut),
        ),
      );
    });

    lineController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        circleController.forward();
      }
    });

    lineController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: Container(
            color: Colors.black,
            height: height,
            width: width,
            child: AnimatedBuilder(
              animation: Listenable.merge([lineController, circleController]),
              builder: (context, child) {
                return CustomPaint(
                  painter: LineCustomPainter(
                    lines,
                    lineAnimation,
                    circleAnimations,
                    lineController.isCompleted,
                    width,
                    height,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    lineController.dispose();
    circleController.dispose();
    super.dispose();
  }
}

class LineCustomPainter extends CustomPainter {
  final List<AnimationOffset> lines;
  final List<Animation<double>> lineAnimation;
  final List<Animation<double>> circleAnimations;
  final bool showCircles;
  final double width;
  final double height;

  LineCustomPainter(
    this.lines,
    this.lineAnimation,
    this.circleAnimations,
    this.showCircles,
    this.width,
    this.height,
  );

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = const Color(0xFF39FF14)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    Paint shadowPaint = Paint()
      ..color = const Color(0xFF39FF14).withOpacity(0.3)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    Paint circlePaint = Paint()
      ..color = const Color(0xFF39FF14)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    Paint circleShadowPaint = Paint()
      ..color = const Color(0xFF39FF14).withOpacity(0.3)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    int i = 0;
    for (var line in lines) {
      double progress = lineAnimation[i].value;
      if (progress == 0) continue;

      final currentPoint = Offset(
        line.start.dx + (line.end.dx - line.start.dx) * progress,
        line.start.dy + (line.end.dy - line.start.dy) * progress,
      );

      canvas.drawLine(line.start, currentPoint, shadowPaint);
      canvas.drawLine(line.start, currentPoint, paint);
      i++;
    }

    if (showCircles) {
      List<Offset> innerPositions = [
        Offset(width / 4, height / 4),
        Offset(width / 2, height / 4),
        Offset(width * 3 / 4, height / 4),
        Offset(height / 4, width / 2),
        Offset(width / 2, width / 2),
        Offset(width * 3 / 4, width / 2),
        Offset(height / 4, width * 3 / 4),
        Offset(width / 2, width * 3 / 4),
        Offset(width * 3 / 4, width * 3 / 4),
      ];

      for (int i = 0; i < innerPositions.length; i++) {
        double angle = circleAnimations[i].value;
        if (angle <= 0) continue;

        final pos = innerPositions[i];
        Rect rect = Rect.fromCircle(center: pos, radius: 25);
        canvas.drawArc(rect, 0, angle, false, circleShadowPaint);
        canvas.drawArc(rect, 0, angle, false, circlePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant LineCustomPainter oldDelegate) => true;
}

class AnimationOffset {
  final Offset start;
  final Offset end;
  AnimationOffset(this.start, this.end);
}
