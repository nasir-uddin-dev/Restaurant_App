import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonWidgets {
  /// -------------------- App Primary Button ----------------------------------
  static Widget primaryButton({
    required BuildContext context,
    required String title,
    VoidCallback? onPressed,
    EdgeInsets? padding,
    TextStyle? style,
  }) {
    return SizedBox(
      height: 50.h,
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          padding: padding ?? EdgeInsets.zero,
          backgroundColor: Color(0xFFDD3131),
          elevation: 0,
          splashFactory: NoSplash.splashFactory,
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
