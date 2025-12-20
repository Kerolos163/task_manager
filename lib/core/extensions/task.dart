import '../../data/app_database.dart';
import '../../feature/Home_Screen/model/task_model.dart';

extension ConvertToModel on Task {
  TaskModel toModel() {
    return TaskModel(
      id: id,
      title: title,
      description: description,
      isCompleted: isCompleted,
      type: type,
      createdAt: createdAt,
    );
  }
}
