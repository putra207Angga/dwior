import 'package:flutter/material.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'dart:ui' as ui;

class SalesChart extends StatelessWidget {
  final List<double> data;
  const SalesChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Center(child: Text("Sediakan data untuk grafik"));
    }
    return Column(
      children: [
        Expanded(
          child: CustomPaint(
            size: Size.infinite,
            painter: _LineChartPainter(data: data),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: ["Sen", "Sel", "Rab", "Kam", "Jum", "Sab", "Min"]
              .map(
                (day) => Text(
                  day,
                  style: const TextStyle(
                    color: POSColors.textSubtle,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<double> data;
  _LineChartPainter({required this.data});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final double maxVal = data.isEmpty
        ? 1.0
        : (data.reduce((a, b) => a > b ? a : b) == 0
              ? 1.0
              : data.reduce((a, b) => a > b ? a : b) * 1.2);
    final double stepX = data.length < 2
        ? size.width
        : size.width / (data.length - 1);

    final path = Path();
    final fillPath = Path();

    // Start point
    double x = 0;
    double y = size.height - (data[0] / maxVal * size.height);
    path.moveTo(x, y);
    fillPath.moveTo(x, size.height);
    fillPath.lineTo(x, y);

    for (int i = 1; i < data.length; i++) {
      double nextX = i * stepX;
      double nextY = size.height - (data[i] / maxVal * size.height);

      // Using cubic bezier for smooth curves
      double controlX = x + (nextX - x) / 2;
      path.cubicTo(controlX, y, controlX, nextY, nextX, nextY);
      fillPath.cubicTo(controlX, y, controlX, nextY, nextX, nextY);

      x = nextX;
      y = nextY;
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    // Draw Fill with Gradient
    final fillPaint = Paint()
      ..shader = ui.Gradient.linear(Offset(0, 0), Offset(0, size.height), [
        POSColors.primary.withValues(alpha: 0.3),
        POSColors.primary.withValues(alpha: 0.0),
      ])
      ..style = PaintingStyle.fill;
    canvas.drawPath(fillPath, fillPaint);

    // Draw Line
    final linePaint = Paint()
      ..color = POSColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, linePaint);

    // Draw Points
    final dotPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final borderPaint = Paint()
      ..color = POSColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (int i = 0; i < data.length; i++) {
      double px = i * stepX;
      double py = size.height - (data[i] / maxVal * size.height);
      canvas.drawCircle(Offset(px, py), 6, dotPaint);
      canvas.drawCircle(Offset(px, py), 6, borderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
