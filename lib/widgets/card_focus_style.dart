import 'package:flutter/material.dart';

/// Theme rules for how a focused card looks, shared by app and Continue Watching cards.

(BorderRadius, BorderRadius) cardBorderRadii(String theme) {
  final (double outer, double inner) = switch (theme) {
    'premium' => (16, 14),
    'glow' => (12, 10),
    'squircle' => (24, 22),
    'classic' => (0, 0),
    'minimal' => (4, 2),
    'capsule' => (100, 98),
    _ => (8, 6),
  };
  return (BorderRadius.circular(outer), BorderRadius.circular(inner));
}

double cardFocusScale(String theme, double width) {
  final double scale = switch (theme) {
    'premium' => 1.15,
    'classic' => 1.0,
    'minimal' => 1.05,
    'glow' || 'squircle' => 1.12,
    _ => 1.1,
  };
  if (width <= 0) return scale;
  // The gap between cards is at least 16px: grow at most 14px per side.
  final double maxScale = 1.0 + (28.0 / width);
  return scale > maxScale ? maxScale : scale;
}

double cardFocusElevation(String theme) => switch (theme) {
      'minimal' => 6,
      'classic' => 8,
      _ => 16,
    };

/// The outline of a focused card, to be laid over it.
///
/// With [pulse], themes with a double outline fade it in and out for a few seconds after it
/// appears and then hold it steady, so that an idle home screen stops drawing.
class CardFocusOutline extends StatefulWidget {
  final bool visible;
  final String theme;
  final Color accentColor;
  final bool pulse;
  final BorderRadius borderRadius;
  final BorderRadius innerBorderRadius;

  const CardFocusOutline({
    super.key,
    required this.visible,
    required this.theme,
    required this.accentColor,
    required this.pulse,
    required this.borderRadius,
    required this.innerBorderRadius,
  });

  @override
  State<CardFocusOutline> createState() => _CardFocusOutlineState();
}

class _CardFocusOutlineState extends State<CardFocusOutline> with SingleTickerProviderStateMixin {
  /// Fades (in or out) of 1.2 s each. Odd, so that the last one ends fully visible.
  static const int _fadeCount = 5;

  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1200), value: 1);

  bool get _pulses => widget.visible && widget.pulse && widget.theme != 'premium' && _singleWidth == null;

  double? get _singleWidth => switch (widget.theme) {
        'classic' => 4,
        'glow' => 3,
        'minimal' => 2,
        _ => null,
      };

  @override
  void initState() {
    super.initState();
    if (_pulses) _startPulse();
  }

  @override
  void didUpdateWidget(CardFocusOutline oldWidget) {
    super.didUpdateWidget(oldWidget);
    final bool appeared = widget.visible && !oldWidget.visible;
    if (!_pulses) {
      _controller.value = 1;
    } else if (appeared || widget.pulse != oldWidget.pulse || widget.theme != oldWidget.theme) {
      _startPulse();
    }
  }

  void _startPulse() {
    _controller.value = 0;
    _controller.repeat(reverse: true, count: _fadeCount);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.visible || widget.theme == 'premium') return const SizedBox();

    final double? singleWidth = _singleWidth;
    if (singleWidth != null) {
      return IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius,
            border: Border.all(color: widget.accentColor, width: singleWidth),
          ),
        ),
      );
    }

    // Its own layer, so that the pulse does not record the card's image and shadow again.
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _DoubleOutlinePainter(
            animation: _controller,
            accentColor: widget.accentColor,
            borderRadius: widget.borderRadius,
            innerBorderRadius: widget.innerBorderRadius,
          ),
        ),
      ),
    );
  }
}

class _DoubleOutlinePainter extends CustomPainter {
  final Animation<double> animation;
  final Color accentColor;
  final BorderRadius borderRadius;
  final BorderRadius innerBorderRadius;

  _DoubleOutlinePainter({
    required this.animation,
    required this.accentColor,
    required this.borderRadius,
    required this.innerBorderRadius,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final double opacity = 0.4 + animation.value * 0.6;
    final Rect rect = Offset.zero & size;
    Border.all(color: accentColor.withValues(alpha: opacity), width: 2)
        .paint(canvas, rect, borderRadius: borderRadius);
    Border.all(color: Colors.black.withValues(alpha: opacity), width: 2)
        .paint(canvas, rect.deflate(2), borderRadius: innerBorderRadius);
  }

  @override
  bool shouldRepaint(_DoubleOutlinePainter oldDelegate) =>
      accentColor != oldDelegate.accentColor ||
      borderRadius != oldDelegate.borderRadius ||
      innerBorderRadius != oldDelegate.innerBorderRadius;
}
