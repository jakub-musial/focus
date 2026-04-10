import 'package:myapp/features/tag/domain/entities/tag_entity.dart';

abstract class TagRepository {
  // Tags
  Future<List<TagEntity>> fetchAllTags();
  Future<TagEntity?> fetchTagById({required int tagId});
  Future<void> addTag({required TagEntity newTagEntity});
  Future<void> updateTag({required TagEntity updatedTagEntity});
  Future<void> deleteTag({required int tagId});

  // TagsOrder
  Future<String> fetchTagsOrder();
  Future<void> updateTagsOrder({required String updatedOrder});
}
