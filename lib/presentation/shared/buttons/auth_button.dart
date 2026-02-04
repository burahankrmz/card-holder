import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthButton extends StatelessWidget {
  final String btnText;
  final Function()? onPressed;
  final bool isActive;
  final bool isProcessing;
  final String inProcessText;

  const AuthButton({
    super.key,
    required this.btnText,
    required this.onPressed,
    required this.isActive,
    this.isProcessing = false,
    this.inProcessText = "",
  });

  @override
  Widget build(BuildContext context) {
    final fs = (Theme.of(context).textTheme.labelLarge?.fontSize ?? 14);
    final indicatorSize = (fs * 1.2).r;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isActive
            ? isProcessing
                  ? null
                  : onPressed
            : null,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 17.h),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return ScaleTransition(
              scale: animation,
              child: FadeTransition(opacity: animation, child: child),
            );
          },
          child: isProcessing
              ? Row(
                  key: const ValueKey('processing'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox.square(
                      dimension: indicatorSize,
                      child: CircularProgressIndicator.adaptive(
                        strokeWidth: (fs * 0.15).r,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Text(inProcessText),
                  ],
                )
              : Text(btnText, key: const ValueKey('normal')),
        ),
      ),
    );
  }
}
