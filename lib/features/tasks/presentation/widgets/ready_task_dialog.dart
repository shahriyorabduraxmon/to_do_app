import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app/assets/app_colors.dart';
import 'package:to_do_app/core/extension/for_context.dart';
import 'package:to_do_app/core/extension/size_extension.dart';
import 'package:to_do_app/features/common/widgets/custom_button.dart';

class ReadyTaskDialog extends StatelessWidget {
  const ReadyTaskDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.white,
      contentPadding: EdgeInsets.all(16.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        "Tasdiqlash",
        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
      ),
      content: Text(
      "Task bajarildimi ?",
      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    ),
      actionsPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomButton(
              onTap: () {
                context.pop(false);
              },
              text: "Yo'q",
              textColor: AppColors.black,
              color: AppColors.bgColor,
              height: 40.h,
              width: context.w * 0.3,
            ),
            CustomButton(
              onTap: () {
                context.pop(true);
              },
              text: "Ha",
              height: 40.h,
              width: context.w * 0.3,
            ),
          ],
        ),
      ],
    );
  }
}
