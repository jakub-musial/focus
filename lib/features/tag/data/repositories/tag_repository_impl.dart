import 'package:myapp/features/auth/domain/repositories/auth_repository.dart';
import 'package:myapp/features/tag/data/datasources/tag_local_datasource.dart';
import 'package:myapp/features/tag/data/datasources/tag_remote_datasource.dart';
import 'package:myapp/features/tag/data/models/tag_model.dart';
import 'package:myapp/features/tag/data/models/tags_order_model.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';
import 'package:myapp/features/tag/domain/repositories/tag_repository.dart';

class TagRepositoryImpl implements TagRepository {
  final TagLocalDatasource _tagLocalDatasource;
  final TagRemoteDatasource _tagRemoteDatasource;
  final AuthRepository _authRepository;

  TagRepositoryImpl(
      {required TagLocalDatasource tagLocalDatasource,
      required TagRemoteDatasource tagRemoteDatasource,
      required AuthRepository authRepository})
      : _tagLocalDatasource = tagLocalDatasource,
        _tagRemoteDatasource = tagRemoteDatasource,
        _authRepository = authRepository;

  // Tags
  @override
  Future<List<TagEntity>> fetchAllTags() async {
    try {
      final allTagsModels = await _tagLocalDatasource.fetchAllTags();
      final allTagsEntites = allTagsModels.map((e) => e.toEntity()).toList();
      return allTagsEntites;
    } catch (e) {
      throw Exception("Error getting tags: $e");
    }
  }

  @override
  Future<TagEntity?> fetchTagById({required int tagId}) async {
    try {
      final tagModel = await _tagLocalDatasource.fetchTagById(tagId: tagId);
      if (tagModel != null) {
        final tagEntity = tagModel.toEntity();
        return tagEntity;
      } else {
        return null;
      }
    } catch (e) {
      throw Exception("Error getting tag: $e");
    }
  }

  @override
  Future<void> addTag({required TagEntity newTagEntity}) async {
    try {
      final tagModel = TagModel.fromEntity(newTagEntity);
      // Local
      await _tagLocalDatasource.addLocalTag(tagModel: tagModel);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _tagRemoteDatasource.addRemoteTag(
            tag: tagModel, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception("Error adding tag: $e");
    }
  }

  @override
  Future<void> updateTag({required TagEntity updatedTagEntity}) async {
    try {
      final updatedTagModel = TagModel.fromEntity(updatedTagEntity);
      // Local
      await _tagLocalDatasource.updateLocalTag(
          updatedTagModel: updatedTagModel);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _tagRemoteDatasource.updateRemoteTag(
            updatedTag: updatedTagModel, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception("Error updating tag: $e");
    }
  }

  @override
  Future<void> deleteTag({required int tagId}) async {
    try {
      // Local
      await _tagLocalDatasource.deleteLocalTag(tagId: tagId);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _tagRemoteDatasource.deleteRemoteTag(
            tagId: tagId, userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception("Error updating tag: $e");
    }
  }

  // TagsOrder
  @override
  Future<String> fetchTagsOrder() {
    try {
      return _tagLocalDatasource.fetchTagsOrder();
    } on Exception catch (e) {
      throw Exception("Error getting tags order: $e");
    }
  }

  @override
  Future<void> updateTagsOrder({required String updatedOrder}) async {
    try {
      final updatedTagOrderModel = TagsOrderModel(
        id: 1,
        order: updatedOrder,
        lastUpdated: DateTime.now(),
      );

      // Local
      await _tagLocalDatasource.updateTagsOrder(
          updatedTagsOrderModel: updatedTagOrderModel);
      // Remote
      final currentUser = await _authRepository.getCurrentUser();
      if (currentUser != null) {
        await _tagRemoteDatasource.updateTagsOrder(
            updatedTagsOrderModel: updatedTagOrderModel,
            userId: currentUser.uid);
      }
    } catch (e) {
      throw Exception("Error updating tag order: $e");
    }
  }
}
