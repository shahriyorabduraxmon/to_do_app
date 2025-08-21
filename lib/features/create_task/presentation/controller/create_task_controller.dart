import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app/core/constants/constants.dart';
import 'package:to_do_app/core/services/database/database_service.dart';
import 'package:to_do_app/core/services/database/model/task_model.dart';
import 'package:to_do_app/core/services/notification/notification_service.dart';
import 'package:to_do_app/features/main/presentation/controller/bloc/main_bloc.dart';

class CreateTaskController {
  final TextEditingController titleCtr = TextEditingController();
  final TextEditingController descriptionCtr = TextEditingController();

  /// -1 disabled
  /// 0 loading
  /// 1 active
  final ValueNotifier<int> buttonCtr = ValueNotifier<int>(-1);

  void buttonCheck(){
    if(buttonCtr.value == 0){
      return;
    }
    if(titleCtr.text.isNotEmpty && descriptionCtr.text.isNotEmpty){
      buttonCtr.value = 1;
    } else {
      buttonCtr.value = -1;
    }
  }

  Future<void> onSave(BuildContext context) async {
    buttonCtr.value = 0;
    final TaskModel task = TaskModel(
        title: titleCtr.text,
        description: descriptionCtr.text,
        createAt: DateTime.now(),
        status: TaskStatus.NOTDONE,
    );
    await DatabaseService.insertTask(task);
    context.read<MainBloc>().add(GetTasksEvent());
    context.pop();

    NotificationService.showInstantNotification(
      id: task.hashCode,
      title: task.title,
      body: "Task muvaffaqiyatli yaratilindi!",
    );

    NotificationService.scheduleNotification(
      id: task.hashCode + 100000,
      title: task.title,
      body: "Task ochilganiga 1 soat bo‘ldi, hali bajarilmadi!",
      scheduledDate: DateTime.now().add(const Duration(hours: 1)),
    );
  }
}