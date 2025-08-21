import 'package:flutter/material.dart';
import 'package:to_do_app/core/extension/size_extension.dart';
import 'package:to_do_app/core/services/database/model/task_model.dart';
import 'package:to_do_app/features/tasks/presentation/controller/tasks_controller.dart';
import 'package:to_do_app/features/tasks/presentation/widgets/tasks_item.dart';

class TasksList extends StatelessWidget {
  const TasksList({super.key, required this.list, required this.controller});

  final List<TaskModel> list;
  final TasksController controller;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16.w),
      itemCount: list.length,
      separatorBuilder: (context, index){
        return 16.verticalSpace;
      },
      itemBuilder: (context, index){
        return TasksItem(
          task: list[index],
          controller: controller,
        );
      },
    );
  }
}
