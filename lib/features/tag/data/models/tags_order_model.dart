import 'package:myapp/core/mappers/entity_convertible.dart';
import 'package:myapp/features/tag/domain/entities/tags_order_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tags_order_model.g.dart';

@JsonSerializable()
class TagsOrderModel with EntityConvertible<TagsOrderModel, TagsOrderEntity> {
  final int id;
  final String order;
  @JsonKey(name: 'last_updated')
  final DateTime lastUpdated;

  TagsOrderModel({
    required this.id,
    required this.order,
    required this.lastUpdated,
  });

  factory TagsOrderModel.fromJson(Map<String, dynamic> json) {
    return _$TagsOrderModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TagsOrderModelToJson(this);

  @override
  TagsOrderEntity toEntity() {
    return TagsOrderEntity(
      id: id,
      order: order,
      lastUpdated: lastUpdated,
    );
  }

  @override
  factory TagsOrderModel.fromEntity(TagsOrderEntity entity) {
    return TagsOrderModel(
      id: entity.id,
      order: entity.order,
      lastUpdated: entity.lastUpdated,
    );
  }
}
