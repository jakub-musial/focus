class UncompletedTasksOrderEntity {
  int id;
  String order;
  DateTime lastUpdated;

  UncompletedTasksOrderEntity({
    required this.id,
    required this.order,
    required this.lastUpdated,
  });
}
