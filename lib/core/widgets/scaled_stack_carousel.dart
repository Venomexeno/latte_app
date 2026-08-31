import 'package:flutter/material.dart';

class ScaledStackCarouselController extends ChangeNotifier {
  ScaledStackCarouselController({
    required this.itemCount,
    int initialIndex = 0,
  }) : _position = _clampPosition(
          initialIndex.toDouble(),
          itemCount,
        );

  int itemCount;
  double _position;

  Future<void> Function(int index, {Curve curve})? _animateHandler;

  double get position => _position;

  set position(double value) {
    final next = _clampPosition(value, itemCount);
    if (next == _position) return;
    _position = next;
    notifyListeners();
  }

  double get visualPosition {
    if (itemCount <= 1) return 0;
    return (itemCount - 1) - _position;
  }

  int get selectedIndex {
    if (itemCount <= 0) return 0;
    return visualPosition.round().clamp(0, itemCount - 1);
  }

  void jumpTo(int index) {
    if (itemCount <= 1) {
      position = 0;
      return;
    }
    position = (itemCount - 1 - index).toDouble();
  }

  Future<void> animateTo(
    int index, {
    Curve curve = Curves.easeInOut,
  }) {
    final handler = _animateHandler;
    if (handler == null) {
      jumpTo(index);
      return Future.value();
    }
    final inverted = itemCount <= 1 ? 0 : itemCount - 1 - index;
    return handler(inverted, curve: curve);
  }

  static double _clampPosition(double value, int itemCount) {
    if (itemCount <= 1) return 0;
    return value.clamp(0.0, (itemCount - 1).toDouble());
  }
}

class ScaledStackCarousel extends StatefulWidget {
  const ScaledStackCarousel({
    super.key,
    required this.controller,
    required this.itemCount,
    required this.itemBuilder,
    this.viewportFraction = 0.4,
    this.scale = 2.0,
  });

  final ScaledStackCarouselController controller;
  final int itemCount;
  final Widget Function(BuildContext context, int index) itemBuilder;
  final double viewportFraction;
  final double scale;

  @override
  State<ScaledStackCarousel> createState() => _ScaledStackCarouselState();
}

class _ScaledStackCarouselState extends State<ScaledStackCarousel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _snapController;
  Animation<double>? _snapAnimation;

  double get _maxPosition {
    if (widget.itemCount <= 1) return 0;
    return (widget.itemCount - 1).toDouble();
  }

  @override
  void initState() {
    super.initState();
    _snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _snapController.addListener(_onSnapTick);
    widget.controller._animateHandler = _animateToIndex;
  }

  @override
  void didUpdateWidget(covariant ScaledStackCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller._animateHandler = null;
      widget.controller._animateHandler = _animateToIndex;
    }
  }

  @override
  void dispose() {
    widget.controller._animateHandler = null;
    _snapController
      ..removeListener(_onSnapTick)
      ..dispose();
    super.dispose();
  }

  void _onSnapTick() {
    final animation = _snapAnimation;
    if (animation == null) return;
    widget.controller.position = animation.value;
  }

  void _onDragUpdate(DragUpdateDetails details, double pageExtent) {
    if (pageExtent <= 0) return;
    _snapController.stop();
    widget.controller.position =
        (widget.controller.position + details.delta.dy / pageExtent)
            .clamp(0.0, _maxPosition);
  }

  void _onDragEnd(DragEndDetails details) {
    final currentPos = widget.controller.position;
    final velocity = details.primaryVelocity ?? 0.0;

    double targetPos = currentPos.roundToDouble();
    if (velocity > 500) {
      targetPos = currentPos.floorToDouble() + 1;
    } else if (velocity < -500) {
      targetPos = currentPos.ceilToDouble() - 1;
    }

    _animateTo(targetPos.clamp(0.0, _maxPosition));
  }

  Future<void> _animateToIndex(int index, {Curve curve = Curves.easeInOut}) {
    return _animateTo(
      index.toDouble().clamp(0.0, _maxPosition),
      curve: curve,
    );
  }

  Future<void> _animateTo(
    double target, {
    Curve curve = Curves.easeOutCubic,
  }) {
    final begin = widget.controller.position;
    _snapAnimation = Tween<double>(begin: begin, end: target).animate(
      CurvedAnimation(parent: _snapController, curve: curve),
    );
    return _snapController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        final pageExtent = size.height * widget.viewportFraction;

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onVerticalDragUpdate: (details) => _onDragUpdate(details, pageExtent),
          onVerticalDragEnd: _onDragEnd,
          child: AnimatedBuilder(
            animation: widget.controller,
            builder: (context, _) {
              final position = widget.controller.visualPosition;
              final slotCount = widget.itemCount + 1;
              final slots = <int>[
                for (var slot = 1; slot < slotCount; slot++)
                  if ((position - slot + 1).abs() <= 2.5) slot,
              ]..sort((a, b) {
                  final da = (position - a + 1).abs();
                  final db = (position - b + 1).abs();
                  return db.compareTo(da);
                });

              return Transform.scale(
                alignment: Alignment.bottomCenter,
                scale: widget.scale,
                child: ClipRect(
                  child: Stack(
                    children: [
                      for (final slot in slots)
                        _ScaledStackItem(
                          slot: slot,
                          position: position,
                          size: size,
                          pageExtent: pageExtent,
                          child: widget.itemBuilder(context, slot - 1),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _ScaledStackItem extends StatelessWidget {
  const _ScaledStackItem({
    required this.slot,
    required this.position,
    required this.size,
    required this.pageExtent,
    required this.child,
  });

  final int slot;
  final double position;
  final Size size;
  final double pageExtent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final distance = (position - slot + 1).abs();
    final isNotOnScreen = (position - slot + 1) > 0;
    final scale = 1 - distance * .38;
    final translateY = (1 - scale).abs() * size.height / 1.5 +
        25 * (distance - 1).clamp(0.0, 1);
    final top = (size.height - pageExtent) / 2 + (slot - position) * pageExtent;

    return Positioned(
      left: 0,
      right: 0,
      top: top,
      height: pageExtent,
      child: Padding(
        padding: EdgeInsets.only(bottom: size.height * .1),
        child: Transform(
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..translateByDouble(
              0.0,
              !isNotOnScreen ? 0.0 : translateY,
              0.0,
              1.0,
            )
            ..scaleByDouble(
              !isNotOnScreen ? 1.0 : scale,
              !isNotOnScreen ? 1.0 : scale,
              1.0,
              1.0,
            ),
          alignment: Alignment.bottomRight,
          child: child,
        ),
      ),
    );
  }
}
