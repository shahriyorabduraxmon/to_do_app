import 'package:flutter/cupertino.dart';
import 'package:to_do_app/core/constants/constants.dart';
import 'package:to_do_app/core/services/database/model/task_model.dart';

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
}