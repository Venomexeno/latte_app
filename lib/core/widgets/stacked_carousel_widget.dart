import 'package:flutter/material.dart';

class StackedCarouselController extends ChangeNotifier {
  double _position = 0.0;

  double get position => _position;

  set position(double value) {
    _position = value;
    notifyListeners();
  }
}

// 2. الـ Widget الأساسي
class StackedCarouselWidget extends StatefulWidget {
  final int itemCount;
  final Widget Function(BuildContext context, int index) itemBuilder;
  final StackedCarouselController controller;
  final double itemHeightFraction;

  const StackedCarouselWidget({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.controller,
    this.itemHeightFraction = 0.56,
  });

  @override
  State<StackedCarouselWidget> createState() => _StackedCarouselWidgetState();
}

class _StackedCarouselWidgetState extends State<StackedCarouselWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _snapController;
  Animation<double>? _snapAnimation;

  @override
  void initState() {
    super.initState();
    // Animation Controller مسؤول عن فيزياء استقرار الكوب بعد السحب
    _snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _snapController.addListener(() {
      if (_snapAnimation != null) {
        widget.controller.position = _snapAnimation!.value;
      }
    });
  }

  @override
  void dispose() {
    _snapController.dispose();
    super.dispose();
  }

  double get _maxPosition =>widget.itemCount <= 1 ? 0.0 : (widget.itemCount - 1).toDouble();

  void _onDragUpdate(DragUpdateDetails details, double itemHeight) {
    _snapController.stop();

    final sensitivity = itemHeight * 0.5;
    final next = widget.controller.position + details.delta.dy / sensitivity;
    widget.controller.position = next.clamp(0.0, _maxPosition);
  }

  void _onDragEnd(DragEndDetails details) {
    final currentPos = widget.controller.position;
    final velocity = details.primaryVelocity ?? 0.0;

    double targetPos = currentPos.roundToDouble();

    if (velocity < -300) {
      targetPos = currentPos.floorToDouble();
    } else if (velocity > 300) {
      targetPos = currentPos.ceilToDouble();
    }

    targetPos = targetPos.clamp(0.0, _maxPosition);

    _snapAnimation = Tween<double>(
      begin: currentPos,
      end: targetPos,
    ).animate(CurvedAnimation(
      parent: _snapController,
      curve: Curves.easeOutCubic,
    ));

    _snapController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemHeight = constraints.maxHeight * widget.itemHeightFraction;

        return GestureDetector(
          onVerticalDragUpdate: (details) => _onDragUpdate(details, itemHeight),
          onVerticalDragEnd: _onDragEnd,
          behavior:
              HitTestBehavior.opaque,
          child: AnimatedBuilder(
            animation: widget.controller,
            builder: (context, _) {
              final double currentPos = widget.controller.position;
              final int lastIndex = widget.itemCount - 1;
              final int baseIndex = currentPos.floor().clamp(0, lastIndex);
              final int startIndex = (baseIndex - 1).clamp(0, lastIndex);
              final int endIndex = (baseIndex + 2).clamp(0, lastIndex);

              final List<Widget> stackChildren = [];

              for (int i = endIndex; i >= startIndex; i--) {
                final double diff = i - currentPos;
                if (diff < -1.0 || diff > 4.0) continue;

                stackChildren.add(
                  _build3DItem(
                    diff: diff,
                    itemHeight: itemHeight,
                    child: widget.itemBuilder(context, i),
                  ),
                );
              }

              return Stack(
                fit: StackFit.expand,
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: stackChildren,
              );
            },
          ),
        );
      },
    );
  }

  Widget _build3DItem({
    required double diff,
    required double itemHeight,
    required Widget child,
  }) {
    double scale = 1.0;
    double translateY = 0.0;
    double opacity = 1.0;

    if (diff < 0) {
      final double t = diff.abs().clamp(0.0, 1.0);
      scale = 1.0 + (t * 0.08);
      translateY = t * (itemHeight * 0.85);
      opacity = 1.0 - t;
    } else {
      // الكوب اللي ورا أصغر ومرفوع عشان يبان طرفه من فوق اللي قدام
      scale = (1.0 - (diff * 0.50)).clamp(0.45, 1.0);
      translateY = -(diff * itemHeight * 0.58);
      if (diff <= 1) {
        opacity = (1.0 - (diff * 0.28)).clamp(0.55, 1.0);
      } else {
        final behindOpacity = 1.0 - 0.28;
        opacity = ((2.0 - diff).clamp(0.0, 1.0) * behindOpacity);
      }
    }

    return Align(
      alignment: Alignment.center,
      child: Transform.translate(
        offset: Offset(0, translateY),
        child: Transform.scale(
          scale: scale,
          alignment: Alignment.bottomCenter,
          child: Opacity(
            opacity: opacity,
            child: SizedBox(
              height: itemHeight,
              width: double.infinity,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
