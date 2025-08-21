import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app/assets/app_colors.dart';
import 'package:to_do_app/core/extension/size_extension.dart';
import 'package:to_do_app/core/navigation/routs_contact.dart';
import 'package:to_do_app/features/common/widgets/custom_button.dart';
import 'package:to_do_app/features/main/presentation/controller/bloc/main_bloc.dart';
import 'package:to_do_app/features/main/presentation/widgets/calendar.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          102.verticalSpace,
          Text(
            'T O D O',
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              color: AppColors.primary,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          16.verticalSpace,
          Calendar(),
          102.verticalSpace,
          BlocBuilder<MainBloc, MainState>(
            builder: (context, state) {
              return CustomButton(
                onTap: () {
                  context.pushNamed(RoutsContact.tasks);
                },
                height: 48.h,
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                text: "Tasklar ro'yxati (${state.tasks.length})",
                color: AppColors.white,
                textColor: AppColors.black,
              );
            },
          ),
          16.verticalSpace,
          CustomButton(
            onTap: () {
              context.pushNamed(RoutsContact.createTask);
            },
            height: 48.h,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            text: "Yangi task yaratish",
            color: AppColors.white,
            textColor: AppColors.black,
          ),
        ],
      ),
    );
  }
}
