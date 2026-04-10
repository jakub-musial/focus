import 'package:drift/drift.dart';
import 'package:myapp/core/constans/database_constants.dart';
import 'package:myapp/core/database/local_database.dart';
import 'package:myapp/features/tag/data/models/tag_model.dart';
import 'package:myapp/features/tag/data/models/tags_order_model.dart';

abstract class TagLocalDatasource {
  // Tags
  Future<List<TagModel>> fetchAllTags();
  Future<TagModel?> fetchTagById({required int tagId});
  Future<void> addLocalTag({required TagModel tagModel});
  Future<void> updateLocalTag({required TagModel updatedTagModel});
  Future<void> deleteLocalTag({required int tagId});

  // TagsOrder
  Future<String> fetchTagsOrder();
  Future<void> updateTagsOrder({required TagsOrderModel updatedTagsOrderModel});
}

class TagLocalDatasourceImpl implements TagLocalDatasource {
  final LocalDatabase _localDatabase;

  TagLocalDatasourceImpl({required LocalDatabase localDatabase})
      : _localDatabase = localDatabase;

  // Tags
  @override
  Future<List<TagModel>> fetchAllTags() async {
    try {
      final tagData = await _localDatabase.select(_localDatabase.tags).get();
      final List<TagModel> allTags = tagData
          .map((row) => TagModel(
                tagId: row.tagId,
                name: row.name,
                color: row.color,
                lastUpdated: row.lastUpdated,
              ))
          .toList();
      return allTags;
    } catch (e) {
      throw Exception("Error getting tags: $e");
    }
  }

  @override
  Future<TagModel?> fetchTagById({required int tagId}) async {
    try {
      final tagData = await (_localDatabase.select(_localDatabase.tags)
            ..where((tags) => tags.tagId.equals(tagId)))
          .getSingleOrNull();

      if (tagData != null) {
        return TagModel(
          tagId: tagData.tagId,
          name: tagData.name,
          color: tagData.color,
          lastUpdated: tagData.lastUpdated,
        );
      } else {
        return null; // Tag not found
      }
    } catch (e) {
      throw Exception("Error getting tag: $e");
    }
  }

  @override
  Future<void> addLocalTag({required TagModel tagModel}) async {
    try {
      await _localDatabase.into(_localDatabase.tags).insert(TagsCompanion(
            tagId: Value(tagModel.tagId),
            name: Value(tagModel.name),
            color: Value(tagModel.color),
            lastUpdated: Value(tagModel.lastUpdated),
          ));
    } catch (e) {
      throw Exception("Error adding tag: $e");
    }
  }

  @override
  Future<void> updateLocalTag({required TagModel updatedTagModel}) async {
    try {
      await (_localDatabase.update(_localDatabase.tags)
            ..where((tags) => tags.tagId.equals(updatedTagModel.tagId)))
          .write(TagsCompanion(
        name: Value(updatedTagModel.name),
        color: Value(updatedTagModel.color),
        lastUpdated: Value(updatedTagModel.lastUpdated),
      ));
    } catch (e) {
      throw Exception("Error updating tag: $e");
    }
  }

  @override
  Future<void> deleteLocalTag({required int tagId}) async {
    try {
      await (_localDatabase.delete(_localDatabase.tags)
            ..where((tags) => tags.tagId.equals(tagId)))
          .go();
    } catch (e) {
      throw Exception("Error deleting tag: $e");
    }
  }

  // TagsOrder
  @override
  Future<String> fetchTagsOrder() async {
    try {
      final tagsOrder = await (_localDatabase.select(_localDatabase.tagsOrder))
          .getSingleOrNull();

      if (tagsOrder != null) {
        return tagsOrder.order;
      } else {
        // Insert a default row if none exists
        await _localDatabase
            .into(_localDatabase.tagsOrder)
            .insertOnConflictUpdate(
              TagsOrderCompanion(
                id: const Value(1),
                order: const Value(defaultTagsOrder),
                lastUpdated: Value(DateTime.now()),
              ),
            );
        return '';
      }
    } catch (e) {
      throw Exception("Error getting tags order: $e");
    }
  }

  @override
  Future<void> updateTagsOrder(
      {required TagsOrderModel updatedTagsOrderModel}) async {
    try {
      await (_localDatabase.update(_localDatabase.tagsOrder)
            ..where((tagsOrder) => tagsOrder.id.equals(1)))
          .write(TagsOrderCompanion(
        order: Value(updatedTagsOrderModel.order),
        lastUpdated: Value(updatedTagsOrderModel.lastUpdated),
      ));
    } catch (e) {
      throw Exception("Error updating tags order: $e");
    }
  }
}
