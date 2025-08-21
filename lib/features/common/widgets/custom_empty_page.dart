import 'package:flutter/material.dart';
import 'package:to_do_app/assets/app_colors.dart';
import 'package:to_do_app/core/extension/lottie_extension.dart';
import 'package:to_do_app/core/extension/size_extension.dart';

class CustomEmptyPage extends StatelessWidget {
  const CustomEmptyPage(
      {super.key,
        required this.lottie,
        required this.title,
      });

  final String lottie;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            lottie.lottie(
              height: 200.w,
              width: 200.w,
            ),
            20.verticalSpace,
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  color: AppColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
              ),
              maxLines: 4,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
