class DeliveryTask {
  final int id;
  final String title;
  final bool isCompleted;

  DeliveryTask({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  factory DeliveryTask.fromJson(Map<String, dynamic> json) {
    return DeliveryTask(
      id: json['id'] as int,
      title: json['title'] as String,
      isCompleted: json['completed'] as bool,
    );
  }
}
