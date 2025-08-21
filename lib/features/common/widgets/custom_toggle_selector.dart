import 'package:flutter/material.dart';
import 'package:to_do_app/assets/app_colors.dart';
import 'package:to_do_app/core/extension/size_extension.dart';

class CustomToggleSelector extends StatelessWidget {
  final List<String> options;
  final ValueNotifier<int> indexCtr;
  final double? height;
  final String? label;
  final Color? selectColor;
  final Color? color;
  final PageController pageController;

  const CustomToggleSelector({
    super.key,
    required this.options,
    required this.indexCtr,
    this.height,
    this.label,
    this.selectColor,
    this.color,
    required this.pageController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(label != null) Text(
          label!,
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            color: AppColors.secondaryText,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        if(label != null)  12.verticalSpace,
        Container(
          height: height ?? 32.h,
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: color ?? AppColors.bgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = (constraints.maxWidth - (4.w * 2)) / options.length;

              return ValueListenableBuilder<int>(
                valueListenable: indexCtr,
                builder: (context, selectedIndex, _) {
                  return Stack(
                    children: [
                      // 🔵 Moving background
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        left: selectedIndex * itemWidth,
                        top: 0,
                        bottom: 0,
                        width: itemWidth,
                        child: Container(
                          decoration: BoxDecoration(
                            color: selectColor ?? AppColors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      // 🔘 Options
                      Row(
                        children: List.generate(options.length, (index) {
                          return Expanded(
                            child: InkWell(
                              onTap: () {
                                indexCtr.value = index;
                                pageController.animateToPage(index, duration: Duration(milliseconds: 250), curve: Curves.easeInOut);
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Center(
                                child: Text(
                                  options[index],
                                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.black,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
