import 'package:myapp/core/mappers/entity_convertible.dart';
import 'package:myapp/features/task/domain/entities/uncompleted_tasks_order_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'uncompleted_tasks_order_model.g.dart';

@JsonSerializable()
class UncompletedTasksOrderModel
    with
        EntityConvertible<UncompletedTasksOrderModel,
            UncompletedTasksOrderEntity> {
  final int id;
  final String order;
  @JsonKey(name: 'last_updated')
  final DateTime lastUpdated;

  UncompletedTasksOrderModel({
    required this.id,
    required this.order,
    required this.lastUpdated,
  });

  factory UncompletedTasksOrderModel.fromJson(Map<String, dynamic> json) {
    return _$UncompletedTasksOrderModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UncompletedTasksOrderModelToJson(this);

  @override
  UncompletedTasksOrderEntity toEntity() {
    return UncompletedTasksOrderEntity(
      id: id,
      order: order,
      lastUpdated: lastUpdated,
    );
  }

  @override
  factory UncompletedTasksOrderModel.fromEntity(
      UncompletedTasksOrderModel model) {
    return UncompletedTasksOrderModel(
      id: model.id,
      order: model.order,
      lastUpdated: model.lastUpdated,
    );
  }
}
