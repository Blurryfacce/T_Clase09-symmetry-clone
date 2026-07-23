import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Estado de carga tipo "skeleton" con barrido de brillo, usado mientras
/// las listas simulan la obtención de datos (ver *_screen.dart).
class ShimmerPlaceholder extends StatefulWidget {
  final double height;
  final BorderRadius borderRadius;

  const ShimmerPlaceholder({
    super.key,
    this.height = 88,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  @override
  State<ShimmerPlaceholder> createState() => _ShimmerPlaceholderState();
}

class _ShimmerPlaceholderState extends State<ShimmerPlaceholder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          height: widget.height,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius,
            gradient: LinearGradient(
              begin: Alignment(-1 + _controller.value * 3, 0),
              end: Alignment(0 + _controller.value * 3, 0),
              colors: const [
                AppColors.surface,
                AppColors.surfaceVariant,
                AppColors.surface,
              ],
            ),
          ),
        );
      },
    );
  }
}
