import 'package:defult_project/src/common/constant/app_colors.dart';
import 'package:defult_project/src/common/utils/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_container.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback ontap;
  final double? height;
  final double? width;
  final Color? buttonColor;
  final Color? shadowColor;

  final Color? textColor;
  final double? fontSize;
  final double? borderRadius;
  final Color? borderColor;
  final Widget? centerWidget;
  final bool? paddingWidth;
  final List<BoxShadow>? boxShadow;
  final FontWeight? fontWeight;
  const CustomButton({
    super.key,
    this.centerWidget,
    required this.text,
    required this.ontap,
    this.height,
    this.width,
    this.buttonColor,
    this.textColor,
    this.fontSize,
    this.borderRadius,
    this.borderColor,
    this.boxShadow,
    this.paddingWidth,
    this.fontWeight,
    this.shadowColor,
  });

  @override
  Widget build(BuildContext context) {
    return paddingWidth == true
        ? CustomContainer(
            width: width ?? double.infinity,
            height: 65.h,
            borderRadius: borderRadius ?? 16.r,
            color: shadowColor ?? AppColors.buttonColor,
            padding: EdgeInsets.only(bottom: 5.h),
            child: DecoratedBox(
              decoration: BoxDecoration(boxShadow: boxShadow ?? []),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shadowColor: shadowColor ?? AppColors.buttonColor,
                  backgroundColor: buttonColor ?? AppColors.buttonColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 16.r),
                    side: BorderSide(color: borderColor ?? Colors.transparent),
                  ),
                ),
                onPressed: ontap,
                child:
                    centerWidget ??
                    TextWidget(
                      text: text,
                      color: textColor ?? AppColors.whiteColor,
                      fontSize: fontSize ?? 17.sp,
                      fontWeight: fontWeight ?? FontWeight.w500,
                    ),
              ),
            ),
          )
        : CustomContainer(
            width: width ?? double.infinity,
            height: height ?? 65.h,
            borderRadius: borderRadius ?? 16.r,
            color: shadowColor ?? AppColors.buttonColor,
            padding: EdgeInsets.only(bottom: 5.h),
            child: DecoratedBox(
              decoration: BoxDecoration(boxShadow: boxShadow ?? []),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shadowColor: shadowColor ?? AppColors.buttonColor,
                  backgroundColor: buttonColor ?? AppColors.buttonColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 16.r),
                    side: BorderSide(color: borderColor ?? Colors.transparent),
                  ),
                ),
                onPressed: ontap,
                child:
                    centerWidget ??
                    TextWidget(
                      text: text,
                      color: textColor ?? AppColors.whiteColor,
                      fontSize: fontSize ?? 17.sp,
                      fontWeight: fontWeight ?? FontWeight.w500,
                    ),
              ),
            ),
          );
  }
}
