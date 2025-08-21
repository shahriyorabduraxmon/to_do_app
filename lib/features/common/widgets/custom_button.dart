import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:to_do_app/assets/app_colors.dart';
import 'package:to_do_app/core/extension/for_context.dart';
import 'package:to_do_app/core/extension/size_extension.dart';
import 'package:to_do_app/features/common/widgets/w_scale_animation.dart';

class CustomButton extends StatelessWidget {
  final double? width;
  final double? height;
  final String text;
  final Color? color;
  final Color? textColor;
  final TextStyle? textStyle;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final GestureTapCallback onTap;
  final BoxBorder? border;
  final double borderRadius;
  final Widget? child;
  final Color? disabledColor;
  final bool isDisabled;
  final bool isLoading;
  final double? scaleValue;
  final List<BoxShadow>? shadow;
  final Gradient? gradient;

  const CustomButton({
    required this.onTap,
    this.child,
    this.text = '',
    this.textColor,
    this.color,
    this.borderRadius = 50,
    this.disabledColor,
    this.isDisabled = false,
    this.isLoading = false,
    this.width,
    this.height,
    this.margin,
    this.padding,
    this.textStyle,
    this.border,
    this.scaleValue,
    this.shadow,
    this.gradient,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return WScaleAnimation(
      scaleValue: scaleValue ?? 0.98,
      onTap: () {
        if (!(isLoading || isDisabled)) {
          onTap();
        }
      },
      isDisabled: isDisabled,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: width ?? context.w - 24.w,
        height: height ?? 50.h,
        margin: margin,
        padding: padding,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isDisabled
              ? (disabledColor ?? AppColors.disabled)
              : color ?? AppColors.primary,
          borderRadius: BorderRadius.circular(borderRadius),
          border: border,
          boxShadow: shadow,
        ),
        child: isLoading
            ? Center(
                child: CupertinoActivityIndicator(
                    color: textColor ?? AppColors.white))
            : AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    height: 1.36,
                    color: textColor ?? AppColors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600
                ),
                child: child ??
                    Text(
                      text,
                      style: textStyle ??
                          Theme.of(context).textTheme.bodyLarge!.copyWith(
                            color: textColor ?? AppColors.white,
                            height: 1.4,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    )
        ),
      ),
    );
  }
}
