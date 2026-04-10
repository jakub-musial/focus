import 'package:json_annotation/json_annotation.dart';
import 'package:myapp/core/mappers/entity_convertible.dart';
import 'package:myapp/features/auth/domain/entities/auth_entity.dart';

part 'auth_model.g.dart';

@JsonSerializable()
class AuthModel with EntityConvertible<AuthModel, AuthEntity> {
  final String uid;
  final String email;
  final String name;

  AuthModel({required this.uid, required this.email, required this.name});

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return _$AuthModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AuthModelToJson(this);

  @override
  AuthEntity toEntity() => AuthEntity(
        uid: uid,
        email: email,
        name: name,
      );

  @override
  factory AuthModel.fromEntity(AuthEntity entity) => AuthModel(
        uid: entity.uid,
        email: entity.email,
        name: entity.name,
      );
}
