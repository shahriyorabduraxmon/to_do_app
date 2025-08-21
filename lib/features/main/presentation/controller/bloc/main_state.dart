part of 'main_bloc.dart';

class MainState extends Equatable {
  final List<TaskModel> tasks;

  const MainState({
    this.tasks = const [],
  });

  MainState copyWith({
    List<TaskModel>? tasks
  }) =>
      MainState(
        tasks: tasks ?? this.tasks,
      );

  @override
  List<Object> get props => [
    tasks,
  ];
}

