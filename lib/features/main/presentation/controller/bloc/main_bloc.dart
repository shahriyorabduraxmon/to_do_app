import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app/core/services/database/database_service.dart';
import 'package:to_do_app/core/services/database/model/task_model.dart';


part 'main_event.dart';
part 'main_state.dart';

class MainBloc extends Bloc<MainEvent, MainState> {
  MainBloc() : super(const MainState()) {
    on<GetTasksEvent>((event, emit) async {
      List<TaskModel> tasks = await DatabaseService.getAllTasks();
      emit(state.copyWith(tasks: tasks));
    });
  }
}
