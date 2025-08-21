import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app/core/extension/size_extension.dart';
import 'package:to_do_app/features/common/widgets/custom_app_bar.dart';
import 'package:to_do_app/features/common/widgets/custom_toggle_selector.dart';
import 'package:to_do_app/features/main/presentation/controller/bloc/main_bloc.dart';
import 'package:to_do_app/features/tasks/presentation/controller/tasks_controller.dart';
import 'package:to_do_app/features/tasks/presentation/widgets/tasks_list.dart';

class TasksPage extends StatelessWidget {
  TasksPage({super.key});

  final TasksController controller = TasksController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Tasklar",
        bottomHeight: 56.h,
        bottom: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: 16.w
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomToggleSelector(
                options: controller.options,
                indexCtr: controller.statusCtr,
                height: 56.h,
                pageController: controller.pageController,
              ),
              20.verticalSpace,
            ],
          ),
        ),
      ),
      body: BlocBuilder<MainBloc, MainState>(
        builder: (context, state) {
          controller.initial(context, tasks: state.tasks);
          return PageView(
            controller: controller.pageController,
            physics: NeverScrollableScrollPhysics(),
            children: [
              TasksList(list: controller.allList, controller: controller,),
              TasksList(list: controller.completedList, controller: controller,),
              TasksList(list: controller.pendingList, controller: controller,),
            ],
          );
        },
      ),
    );
  }
}
