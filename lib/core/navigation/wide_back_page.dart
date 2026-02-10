import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Fraction of screen width (from the leading edge) that responds to the
/// interactive back gesture. 0.35 ≈ the left third of the screen.
const double kBackGestureWidthFraction = 0.35;

// ---------------------------------------------------------------------------
// Page (use with go_router's pageBuilder)
// ---------------------------------------------------------------------------

/// A [Page] that provides iOS-style slide transitions with a wider
/// swipe-to-go-back gesture area than the default 20 px edge strip.
class WideBackPage<T> extends Page<T> {
  final Widget child;

  const WideBackPage({required this.child, super.key});

  @override
  Route<T> createRoute(BuildContext context) {
    return _WideBackRoute<T>(page: this);
  }
}

// ---------------------------------------------------------------------------
// PageRoute
// ---------------------------------------------------------------------------

class _WideBackRoute<T> extends PageRoute<T> {
  _WideBackRoute({required WideBackPage<T> page}) : super(settings: page);

  WideBackPage<T> get _page => settings as WideBackPage<T>;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 400);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 400);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return _page.child;
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return CupertinoPageTransition(
      primaryRouteAnimation: animation,
      secondaryRouteAnimation: secondaryAnimation,
      linearTransition: navigator?.userGestureInProgress ?? false,
      child: _WideBackGestureDetector(route: this, child: child),
    );
  }

  /// The route's [AnimationController], exposed for the gesture controller.
  AnimationController get animationController => controller!;

  /// Whether the interactive pop gesture is currently allowed.
  bool get canPopWithGesture {
    if (isFirst) return false;
    if (willHandlePopInternally) return false;
    if (!animation!.isCompleted) return false;
    if (navigator == null) return false;
    return true;
  }
}

// ---------------------------------------------------------------------------
// Gesture detector
// ---------------------------------------------------------------------------

class _WideBackGestureDetector extends StatefulWidget {
  final _WideBackRoute<dynamic> route;
  final Widget child;

  const _WideBackGestureDetector({required this.route, required this.child});

  @override
  State<_WideBackGestureDetector> createState() =>
      _WideBackGestureDetectorState();
}

class _WideBackGestureDetectorState extends State<_WideBackGestureDetector> {
  _BackGestureController? _controller;

  void _onDragStart(DragStartDetails details) {
    if (!widget.route.canPopWithGesture) return;
    _controller = _BackGestureController(route: widget.route);
  }

  void _onDragUpdate(DragUpdateDetails details) {
    _controller?.dragUpdate(
      (details.primaryDelta ?? 0) / context.size!.width,
    );
  }

  void _onDragEnd(DragEndDetails details) {
    _controller?.dragEnd(
      (details.primaryVelocity ?? 0) / context.size!.width,
    );
    _controller = null;
  }

  void _onDragCancel() {
    _controller?.dragEnd(0);
    _controller = null;
  }

  @override
  Widget build(BuildContext context) {
    final dragWidth = MediaQuery.sizeOf(context).width * kBackGestureWidthFraction +
        MediaQuery.paddingOf(context).left;

    return Stack(
      fit: StackFit.passthrough,
      children: [
        widget.child,
        PositionedDirectional(
          start: 0,
          width: dragWidth,
          top: 0,
          bottom: 0,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onHorizontalDragStart: _onDragStart,
            onHorizontalDragUpdate: _onDragUpdate,
            onHorizontalDragEnd: _onDragEnd,
            onHorizontalDragCancel: _onDragCancel,
            excludeFromSemantics: true,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Controller (drives the route animation during the drag)
// ---------------------------------------------------------------------------

class _BackGestureController {
  final _WideBackRoute<dynamic> route;

  _BackGestureController({required this.route}) {
    route.navigator!.didStartUserGesture();
  }

  void dragUpdate(double delta) {
    route.animationController.value -= delta;
  }

  void dragEnd(double velocity) {
    const minFlingVelocity = 1.0; // animation-value per second

    final controller = route.animationController;

    if (velocity.abs() >= minFlingVelocity) {
      // Strong swipe — fling in the swipe direction.
      controller.fling(velocity: -velocity);
    } else if (controller.value <= 0.5) {
      // Past the halfway point — complete the pop.
      controller.fling(velocity: -1.0);
    } else {
      // Not far enough — snap back.
      controller.fling(velocity: 1.0);
    }

    if (controller.isAnimating) {
      late final AnimationStatusListener listener;
      listener = (status) {
        route.navigator?.didStopUserGesture();
        controller.removeStatusListener(listener);
      };
      controller.addStatusListener(listener);
    } else {
      route.navigator?.didStopUserGesture();
    }
  }
}
