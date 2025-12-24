import 'dart:math';

import 'package:flutter/material.dart';

class TransformPage extends StatelessWidget {
  const TransformPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transform')),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: CustomPaint(painter: _TransformPainter()),
      ),
    );
  }
}

class _TransformPainter extends CustomPainter {
  final _circlePaint = Paint()
    ..color = Colors.blue
    ..style = PaintingStyle.fill;

  final _linePaint = Paint()
    ..color = Colors.red
    ..style = PaintingStyle.fill
    ..strokeCap = StrokeCap.round
    ..strokeWidth = 5;

  final _gridPaint = Paint()
    ..color = Colors.grey
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1;

  final _dotPaint = Paint()
    ..color = Colors.orange
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeWidth = 5;

  final step = 20.0;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width / 2, size.height / 2);

    _drawGrid(canvas, size);
    _drawParts(canvas);
    _drawDot(canvas, size);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }

  void _drawParts(Canvas canvas) {
    canvas.drawCircle(Offset(0, 0), 50, _circlePaint);
    canvas.drawLine(Offset(20, 20), Offset(50, 50), _linePaint);
  }

  void _drawGrid(Canvas canvas, Size size) {
    _drawPartGrid(canvas, size);

    canvas.save();
    canvas.scale(1, -1);
    _drawPartGrid(canvas, size);
    canvas.restore();

    canvas.save();
    canvas.scale(-1, 1);
    _drawPartGrid(canvas, size);
    canvas.restore();

    canvas.save();
    canvas.scale(-1, -1);
    _drawPartGrid(canvas, size);
    canvas.restore();
  }

  void _drawPartGrid(Canvas canvas, Size size) {
    // 横线
    canvas.save();
    for (int i = 0; i < size.height / 2 / step; i++) {
      canvas.drawLine(Offset(0, 0), Offset(size.width / 2, 0), _gridPaint);
      canvas.translate(0, step);
    }
    canvas.restore();

    // 竖线
    canvas.save();
    for (int i = 0; i < size.width / 2 / step; i++) {
      canvas.drawLine(Offset(0, 0), Offset(0, size.height / 2), _gridPaint);
      canvas.translate(step, 0);
    }
    canvas.restore();
  }

  void _drawDot(Canvas canvas, Size size) {
    canvas.save();
    final count = 12;
    for (int i = 0; i < count; i++) {
      if (i > 0) {
        canvas.rotate(2 * pi / count);
      }
      canvas.drawLine(Offset(0, -105), Offset(0, -75), _dotPaint);
    }
    canvas.restore();
  }
}
