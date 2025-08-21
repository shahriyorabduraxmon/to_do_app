import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app/assets/app_colors.dart';
import 'package:to_do_app/core/constants/constants.dart';
import 'package:to_do_app/core/extension/date_extension.dart';
import 'package:to_do_app/core/extension/size_extension.dart';
import 'package:to_do_app/core/services/database/database_service.dart';
import 'package:to_do_app/core/services/database/model/task_model.dart';
import 'package:to_do_app/core/services/notification/notification_service.dart';
import 'package:to_do_app/features/main/presentation/controller/bloc/main_bloc.dart';
import 'package:to_do_app/features/tasks/presentation/controller/tasks_controller.dart';
import 'package:to_do_app/features/tasks/presentation/widgets/ready_task_dialog.dart';

class TasksItem extends StatelessWidget {
  const TasksItem({super.key, required this.task, required this.controller});

  final TaskModel task;

  final TasksController controller;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(task.status == TaskStatus.NOTDONE){
          showDialog(
            context: context,
            builder: (ctx) {
              return ReadyTaskDialog();
            },
          ).then((value) async {
            if(value is  bool && value){
              final updatedTask = task.copyWith(status: TaskStatus.DONE);
              await DatabaseService.updateTask(updatedTask);
              context.read<MainBloc>().add(GetTasksEvent());
              NotificationService.showInstantNotification(
                id: task.hashCode,
                title: task.title,
                body: "Task muvaffaqiyatli bajarildi!",
              );
            }
          });
        }
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16)
        ),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    task.title,
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: task.status == TaskStatus.DONE ? AppColors.green : AppColors.red,
                      borderRadius: BorderRadius.circular(50)
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(8.w),
                      child: Text(
                        task.status == TaskStatus.DONE ? "Bajarilgan" : "Bajarilmagan",
                        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.white
                        ),
                      ),
                    ),
                  )
                ],
              ),
              12.verticalSpace,
              Text(
                task.description,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 100,
              ),
              12.verticalSpace,
              Row(
                children: [
                  Spacer(),
                  Text(
                    task.createAt.toString().formattedDateTime,
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
