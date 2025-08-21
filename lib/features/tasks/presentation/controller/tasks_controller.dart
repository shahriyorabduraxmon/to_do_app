import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app/core/constants/constants.dart';
import 'package:to_do_app/core/services/database/database_service.dart';
import 'package:to_do_app/core/services/database/model/task_model.dart';
import 'package:to_do_app/core/services/notification/notification_service.dart';
import 'package:to_do_app/features/main/presentation/controller/bloc/main_bloc.dart';

class TasksController {
  final PageController pageController = PageController();

  final List<String> options = ['Hammasi', "Bajarilgan", "Bajarilmagan"];
  final ValueNotifier<int> statusCtr = ValueNotifier<int>(0);

  final List<TaskModel> allList = [];
  final List<TaskModel> completedList = [];
  final List<TaskModel> pendingList = [];

  void initial (BuildContext context, {required List<TaskModel> tasks}){
    allList.clear();
    completedList.clear();
    pendingList.clear();
    allList.addAll(tasks);
    allList.forEach((task) {
      if(task.status == TaskStatus.DONE){
        completedList.add(task);
      } else {
        pendingList.add(task);
      }
    });
  }



  Future<void> onDone(BuildContext context, {required TaskModel task}) async {
    task.copyWith(
        status: TaskStatus.DONE
    );
    await DatabaseService.updateTask(task);
    context.read<MainBloc>().add(GetTasksEvent());

    NotificationService.showInstantNotification(
      id: task.hashCode,
      title: task.title,
      body: "Task muvaffaqiyatli bajarildi!",
    );

    NotificationService.cancelNotification(task.hashCode + 100000);
  }
}