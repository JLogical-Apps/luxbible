import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:style/src/color_library.dart';
import 'package:style/src/style_context_extensions.dart';
import 'package:style/src/widgets/styled_material.dart';

class StyledTimedCriticalButton extends HookWidget {
  final Widget label;
  final Function() onPressed;
  final Duration duration;

  const StyledTimedCriticalButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.duration = const Duration(seconds: 3),
  });

  @override
  Widget build(BuildContext context) {
    // Reduced motion would otherwise cut the wait to a fraction of a second.
    final controller = useAnimationController(duration: duration, animationBehavior: .preserve);
    useEffect(() {
      controller.forward();
      return null;
    }, [controller]);
    final progress = useAnimation(controller);

    final color = context.colors.backgroundCritical;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: StyledMaterial.overlay(
        isEnabled: progress == 1,
        onPressed: onPressed,
        borderRadius: .circular(8),
        child: Stack(
          fit: .expand,
          children: [
            ColoredBox(color: color.withValues(alpha: 0.55)),
            FractionallySizedBox(
              alignment: .centerLeft,
              widthFactor: progress,
              child: ColoredBox(color: color),
            ),
            Center(
              child: DefaultTextStyle(
                style: context.textStyle.labelLg.copyWith(color: color.foreground()),
                child: label,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
