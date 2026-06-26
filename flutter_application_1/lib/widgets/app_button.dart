import 'package:flutter/material.dart';
import '../theme/theme.dart';

enum ButtonVariant { primary, secondary, ghost }

class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    this.icon,
    this.variant = ButtonVariant.primary,
    this.loading = false,
    this.disabled = false,
    this.onPressed,
    this.style,
  });

  final String label;
  final Widget? icon;
  final ButtonVariant variant;
  final bool loading;
  final bool disabled;
  final VoidCallback? onPressed;
  final ButtonStyle? style;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _pressed = false;

  bool get _isDisabled => widget.disabled || widget.loading;

  Color get _bgColor {
    switch (widget.variant) {
      case ButtonVariant.secondary:
        return AppColors.green;
      case ButtonVariant.ghost:
        return Colors.transparent;
      case ButtonVariant.primary:
        return AppColors.maroon;
    }
  }

  Color get _textColor {
    if (widget.variant == ButtonVariant.ghost) return AppColors.maroon;
    return AppColors.surface;
  }

  double get _minHeight => widget.variant == ButtonVariant.ghost ? 42 : 52;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _isDisabled ? null : (_) => setState(() => _pressed = true),
      onTapUp: _isDisabled
          ? null
          : (_) {
              setState(() => _pressed = false);
              widget.onPressed?.call();
            },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: (_pressed && !_isDisabled) ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 80),
        child: Opacity(
          opacity: _isDisabled ? 0.55 : 1.0,
          child: Container(
            constraints: BoxConstraints(minHeight: _minHeight),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: _bgColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                if (widget.loading)
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: widget.variant == ButtonVariant.ghost
                          ? AppColors.maroon
                          : AppColors.surface,
                    ),
                  )
                else ...[
                  if (widget.icon != null) ...[
                    widget.icon!,
                    const SizedBox(width: 8),
                  ],
                  Text(
                    widget.label.toUpperCase(),
                    style: TextStyle(
                      color: _textColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}