import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:to_do_app/assets/app_colors.dart';
import 'package:to_do_app/core/extension/size_extension.dart';
import 'package:to_do_app/features/common/widgets/custom_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.secondary,
    this.action = const <Widget>[],
    this.bottomHeight = 1,
    this.bottom,
  });

  final List<Widget> action;
  final String title;
  final String? secondary;
  final double bottomHeight;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      backgroundColor: AppColors.white,
      scrolledUnderElevation: 0,
      toolbarHeight: 76.h + bottomHeight,
      automaticallyImplyLeading: false,
      leadingWidth: 0,
      title: SizedBox(
        height: 76.h,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: CustomButton(
                onTap: (){
                  Navigator.of(context).pop();
                },
                color: AppColors.white,
                height: 40.w,
                width: 40.w,
                child: SizedBox(
                  height: 40.w,
                  width: 40.w,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: AppColors.border,
                            width: 1.w
                        )
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(4.w),
                      child: Icon(
                        Icons.chevron_left_sharp,
                        size: 24.w,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 64.w,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: AppColors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                    ),
                    if(secondary != null) 6.verticalSpace,
                    if(secondary != null) Text(
                      secondary!,
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: AppColors.secondaryText,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            if(action.isNotEmpty) Align(
              alignment: Alignment.centerRight,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                children: action,
              ),
            ),
          ],
        ),
      ),
      bottom: PreferredSize(
          preferredSize: Size.fromHeight(bottomHeight),
          child: Column(
            children: [
              if(bottom != null) bottom!,
              Divider(
                height: 1.h,
                color: AppColors.disabled,
              )
            ],
          )
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 76.h + bottomHeight);
}
