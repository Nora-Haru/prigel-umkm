import 'package:flutter/material.dart';
import 'theme.dart';

// Enum untuk memilih jenis logo
enum LogoType { infinityP, marketPulse, pacitanBloom }

class PrigelLogo extends StatelessWidget {
  final double size;
  final bool isLightMode;
  final LogoType type; // Tambahkan parameter tipe logo

  const PrigelLogo({
    super.key,
    this.size = 100,
    this.isLightMode = false,
    this.type = LogoType
        .pacitanBloom, // GANTI DISINI UNTUK COBA LOGO LAIN (infinityP, marketPulse, pacitanBloom)
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _LogoPainter(
          primary: isLightMode ? PrigelTheme.primaryBlue : Colors.white,
          accent: PrigelTheme.accentOrange,
          type: type,
        ),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  final Color primary;
  final Color accent;
  final LogoType type;

  _LogoPainter({
    required this.primary,
    required this.accent,
    required this.type,
  });

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case LogoType.infinityP:
        _drawInfinityP(canvas, size);
        break;
      case LogoType.marketPulse:
        _drawMarketPulse(canvas, size);
        break;
      case LogoType.pacitanBloom:
        _drawPacitanBloom(canvas, size);
        break;
    }
  }

  // --- LOGO 1: INFINITY P ---
  void _drawInfinityP(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.18
      ..strokeCap = StrokeCap.round;

    // Bagian Batang (Biru)
    paint.color = primary;
    Path stem = Path();
    stem.moveTo(size.width * 0.3, size.height * 0.9);
    stem.lineTo(size.width * 0.3, size.height * 0.3);
    canvas.drawPath(stem, paint);

    // Bagian Kepala P (Oranye - Melengkung)
    paint.color = accent;
    Path loop = Path();
    loop.moveTo(size.width * 0.3, size.height * 0.3);
    // Kurva Bezier untuk membuat lengkungan P yang dinamis
    loop.cubicTo(
      size.width * 0.9,
      size.height * 0.1, // Control point 1
      size.width * 0.9,
      size.height * 0.7, // Control point 2
      size.width * 0.3,
      size.height * 0.55, // End point
    );
    canvas.drawPath(loop, paint);
  }

  // --- LOGO 2: MARKET PULSE ---
  void _drawMarketPulse(Canvas canvas, Size size) {
    final Paint paintFill = Paint()..style = PaintingStyle.fill;

    // Tas Belanja (Biru)
    paintFill.color = primary;
    RRect bagBody = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.15,
        size.height * 0.3,
        size.width * 0.7,
        size.height * 0.6,
      ),
      Radius.circular(size.width * 0.15),
    );
    canvas.drawRRect(bagBody, paintFill);

    // Gagang Tas (Stroke)
    final Paint paintStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.1
      ..color = primary
      ..strokeCap = StrokeCap.round;

    Path handle = Path();
    handle.moveTo(size.width * 0.3, size.height * 0.3);
    handle.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.05,
      size.width * 0.7,
      size.height * 0.3,
    );
    canvas.drawPath(handle, paintStroke);

    // Garis Detak Jantung (Oranye - ZigZag)
    Paint pulsePaint = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    Path pulse = Path();
    pulse.moveTo(size.width * 0.25, size.height * 0.6); // Kiri
    pulse.lineTo(size.width * 0.4, size.height * 0.6); // Datar
    pulse.lineTo(size.width * 0.5, size.height * 0.45); // Naik Puncak
    pulse.lineTo(size.width * 0.6, size.height * 0.75); // Turun Lembah
    pulse.lineTo(size.width * 0.75, size.height * 0.6); // Naik Datar

    canvas.drawPath(pulse, pulsePaint);
  }

  // --- LOGO 3: PACITAN BLOOM ---
  void _drawPacitanBloom(Canvas canvas, Size size) {
    final Paint paint = Paint()..style = PaintingStyle.fill;
    double center = size.width / 2;
    double petalSize = size.width * 0.4;
    double offset = size.width * 0.05; // Jarak antar kelopak

    // Kelopak Kiri Atas (Biru Utama)
    paint.color = primary;
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(
          center - petalSize - offset,
          center - petalSize - offset,
          petalSize,
          petalSize,
        ),
        topLeft: Radius.circular(petalSize),
        bottomRight: Radius.circular(petalSize / 2),
      ),
      paint,
    );

    // Kelopak Kanan Atas (Oranye - Aksen)
    paint.color = accent;
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(
          center + offset,
          center - petalSize - offset,
          petalSize,
          petalSize,
        ),
        topRight: Radius.circular(petalSize),
        bottomLeft: Radius.circular(petalSize / 2),
      ),
      paint,
    );

    // Kelopak Kiri Bawah (Oranye - Aksen)
    paint.color = accent;
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(
          center - petalSize - offset,
          center + offset,
          petalSize,
          petalSize,
        ),
        bottomLeft: Radius.circular(petalSize),
        topRight: Radius.circular(petalSize / 2),
      ),
      paint,
    );

    // Kelopak Kanan Bawah (Biru Utama)
    paint.color = primary;
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(center + offset, center + offset, petalSize, petalSize),
        bottomRight: Radius.circular(petalSize),
        topLeft: Radius.circular(petalSize / 2),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
