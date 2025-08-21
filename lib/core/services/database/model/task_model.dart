import 'package:to_do_app/core/constants/constants.dart';

class TaskModel {
  final int? id;
  final String title;
  final String description;
  final DateTime createAt;
  final TaskStatus status;

  TaskModel({
    this.id,
    required this.title,
    required this.description,
    required this.createAt,
    required this.status,
  });

  TaskModel copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? createAt,
    TaskStatus? status,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createAt: createAt ?? this.createAt,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'create_at': createAt.toIso8601String(),
      'status': status.index,
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String,
      createAt: DateTime.parse(map['create_at'] as String),
      status: TaskStatus.values[map['status'] as int],
    );
  }
}
