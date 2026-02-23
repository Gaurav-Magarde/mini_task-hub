class TaskModel {
  final String title;
  final bool isCompleted;
  final String id;
  final String userId;
  final String createdAt;
  TaskModel({
    required this.isCompleted,
    required this.userId,
    required this.title,
    required this.createdAt,
    required this.id,
  });

  Map<String,dynamic> toMap(){
    return {
      'id': id,
      'user_id' : userId,
      'created_at' : createdAt,
      'is_completed' : isCompleted,
      'title' : title
    };
  }
}
