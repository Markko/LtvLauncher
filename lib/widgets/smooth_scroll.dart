import 'dart:math';

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Like [Scrollable.ensureVisible] with an animation, but repeated calls keep one movement going.
///
/// [Scrollable.ensureVisible] starts a new animation on every call. While a D-pad key is held that
/// is about ten times per second, and each start loses the current speed, so the list visibly
/// stops and jumps. Here a call during a movement only changes where it is heading.
void smoothEnsureVisible(BuildContext context, {double alignment = 0.5}) {
  final RenderObject? target = context.findRenderObject();
  if (target == null || !target.attached) return;

  RenderObject object = target;
  ScrollableState? scrollable = Scrollable.maybeOf(context);
  while (scrollable != null) {
    final ScrollPosition position = scrollable.position;
    final Rect rect = MatrixUtils.transformRect(target.getTransformTo(object), target.paintBounds);
    final double offset = RenderAbstractViewport.of(object)
        .getOffsetToReveal(object, alignment, rect: rect, axis: position.axis)
        .offset;
    _glideTo(position, offset.clamp(position.minScrollExtent, position.maxScrollExtent));

    object = scrollable.context.findRenderObject()!;
    scrollable = Scrollable.maybeOf(scrollable.context);
  }
}

void _glideTo(ScrollPosition position, double target) {
  if (position is! ScrollPositionWithSingleContext) {
    position.jumpTo(target);
    return;
  }
  // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
  final ScrollActivity? current = position.activity;
  if (current is _GlideActivity) {
    current.target = target;
  } else if ((target - position.pixels).abs() >= _GlideActivity.stopDistance) {
    position.beginActivity(_GlideActivity(position, target, position.context.vsync));
  }
}

/// Moves towards [target] as a critically damped spring: no overshoot, and no jump in speed when
/// the target changes.
class _GlideActivity extends ScrollActivity {
  _GlideActivity(ScrollPositionWithSingleContext position, this.target, TickerProvider vsync)
      : _position = position,
        super(position) {
    _ticker = vsync.createTicker(_tick)..start();
  }

  /// Spring frequency in rad/s. A single step is 90% done after about 0.18 s.
  static const double _frequency = 22;
  static const double stopDistance = 0.5;
  static const double _stopVelocity = 10;

  final ScrollPosition _position;
  double target;
  double _velocity = 0;
  Duration? _lastElapsed;
  late final Ticker _ticker;

  void _tick(Duration elapsed) {
    final Duration? last = _lastElapsed;
    _lastElapsed = elapsed;
    // The first tick only sets the time base; assume one 60 Hz frame. A long stall must not jump.
    final double dt = last == null ? 1 / 60 : min((elapsed - last).inMicroseconds / 1e6, 0.05);

    final double distance = _position.pixels - target;
    final double c = _velocity + _frequency * distance;
    final double decay = exp(-_frequency * dt);
    final double next = (distance + c * dt) * decay;
    _velocity = (_velocity - _frequency * c * dt) * decay;

    if (next.abs() < stopDistance && _velocity.abs() < _stopVelocity) {
      delegate.setPixels(target);
      delegate.goIdle();
    } else {
      delegate.setPixels(target + next);
    }
  }

  @override
  bool get shouldIgnorePointer => false;

  @override
  bool get isScrolling => true;

  @override
  double get velocity => _velocity;

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }
}
