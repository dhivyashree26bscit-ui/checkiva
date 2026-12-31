import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Vector Checkiva logo rendered cleanly at any size.
/// Combines a Royal Indigo squircle, Peacock Teal lotus-petal arc,
/// and Saffron Gold checkmark with a bindi-inspired precision dot.
class CheckivaLogo extends StatelessWidget {
  final double size;

  const CheckivaLogo({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _CheckivaLogoPainter()),
    );
  }
}

class _CheckivaLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 256.0;
    canvas.save();
    canvas.scale(s, s);

    // Squircle background
    final bgRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(12, 12, 232, 232),
      const Radius.circular(56),
    );
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.royalIndigo, AppColors.nightBackground],
      ).createShader(bgRect.outerRect);
    canvas.drawRRect(bgRect, bgPaint);

    // Outer lotus-petal arc
    final petalPath = Path()
      ..moveTo(128, 52)
      ..cubicTo(92, 70, 72, 104, 72, 140)
      ..cubicTo(72, 174, 96, 198, 128, 206)
      ..cubicTo(160, 198, 184, 174, 184, 140)
      ..cubicTo(184, 104, 164, 70, 128, 52)
      ..close();
    final tealPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeJoin = StrokeJoin.round
      ..shader = const LinearGradient(
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
        colors: [AppColors.peacockTeal, AppColors.peacockTealLight],
      ).createShader(const Rect.fromLTWH(72, 52, 112, 154));
    canvas.drawPath(petalPath, tealPaint);

    // Signature Checkiva checkmark
    final checkPath = Path()
      ..moveTo(88, 134)
      ..lineTo(116, 162)
      ..lineTo(176, 94);
    final goldPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.saffronGoldLight, AppColors.saffronGold],
      ).createShader(const Rect.fromLTWH(88, 94, 88, 68));
    canvas.drawPath(checkPath, goldPaint);

    // Precision accent dot
    final dotPaint = Paint()..color = AppColors.saffronGoldLight;
    canvas.drawCircle(const Offset(128, 84), 7, dotPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Reusable horizontal Checkiva brand lockup (logo + wordmark + optional tagline).
class CheckivaBrandHeader extends StatelessWidget {
  final double logoSize;
  final bool showTagline;
  final Color? textColor;

  const CheckivaBrandHeader({
    super.key,
    this.logoSize = 36,
    this.showTagline = false,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = textColor ?? Theme.of(context).appBarTheme.foregroundColor;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CheckivaLogo(size: logoSize),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Checkiva',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
            ),
            if (showTagline)
              Text(
                'Verify. Track. Simplify.',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: color?.withValues(alpha: 0.8),
                    ),
              ),
          ],
        ),
      ],
    );
  }
}
