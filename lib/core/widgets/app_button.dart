import 'package:flutter/material.dart';
import '../constants/color_constants.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool enabled;

  // >>> OPTIONAL CUSTOMIZATION <<<
  final Color? textColor;
  final double? textSize;
  final List<Color>? gradientColors;
  final double? width;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,

    // optional parameters
    this.textColor,
    this.textSize,
    this.gradientColors,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final bool canTap = enabled && !isLoading;

    // Default gradient fallback
    final List<Color> defaultGradient = enabled
        ? [
            AppColors.primaryBlueDark.withOpacity(0.7),
            AppColors.primaryBlue.withOpacity(0.7),
          ]
        : [
            AppColors.primaryBlueDark.withOpacity(0.4),
            AppColors.primaryBlue.withOpacity(0.4),
          ];

    return SizedBox(
      width: width ?? double.infinity, // <= custom width or full width
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors ?? defaultGradient, // <= optional gradient
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: ElevatedButton(
          onPressed: canTap ? onPressed : null,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: Colors.transparent,
            disabledBackgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            splashFactory: NoSplash.splashFactory,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: isLoading
              ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                  ),
                )
              : Text(
                  label,
                  style: TextStyle(
                    fontSize: textSize ?? 16, // <= optional
                    color: textColor ?? AppColors.white, // <= optional
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }
}
