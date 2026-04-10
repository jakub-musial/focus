import 'package:flutter/material.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';
import 'package:myapp/features/tag/domain/repositories/tag_repository.dart';
import 'package:myapp/shared/default_tag.dart';

class TagUsecases {
  final TagRepository _tagRepository;

  TagUsecases({required TagRepository tagRepository})
      : _tagRepository = tagRepository;

  Future<List<TagEntity>> fetchAllTags() async {
    return await _tagRepository.fetchAllTags();
  }

  Future<TagEntity> fetchTagById({required int? tagId}) async {
    try {
      if (tagId == null) {
        return defaultTag;
      }
      final tag = await _tagRepository.fetchTagById(tagId: tagId);
      return tag ?? defaultTag;
    } catch (e) {
      throw Exception('Failed to fetch tag by ID: $e');
    }
  }

  Future<void> addTag({required String name, required Color color}) async {
    try {
      // Clean up the name from leading and trailing whitespace
      final cleanedName = name.trim();
      if (cleanedName.isEmpty) {
        throw Exception('Tag name cannot be empty');
      }

      // Check for duplicate tag names
      final existingTags = await _tagRepository.fetchAllTags();
      if (existingTags.any((tag) => tag.name == cleanedName)) {
        throw Exception('A tag with the name "$cleanedName" already exists');
      }

      // Create and add the tag
      final newTagEntity = TagEntity(
        tagId: DateTime.now().millisecondsSinceEpoch,
        name: cleanedName,
        color: color,
        lastUpdated: DateTime.now(),
      );
      await _tagRepository.addTag(newTagEntity: newTagEntity);

      // Update tag order
      final currentOrder = await _tagRepository.fetchTagsOrder();
      await _tagRepository.updateTagsOrder(
        updatedOrder: currentOrder.isEmpty
            ? "${newTagEntity.tagId}"
            : "$currentOrder, ${newTagEntity.tagId}",
      );
    } catch (e) {
      throw Exception('Failed to add tag: $e');
    }
  }

  Future<void> updateTag(
      {required int tagId, String? name, Color? color}) async {
    try {
      // Try to get tag by tagId to ensure it exists
      final editedTag = await _tagRepository.fetchTagById(tagId: tagId);
      if (editedTag == null) {
        throw Exception('Tag with id $tagId not found');
      }

      // Create a new TagEntity with the trimmed name
      final trimmedName = name?.trim() ?? editedTag.name;
      if (trimmedName.isEmpty) {
        throw Exception('Tag name cannot be empty');
      }
      final updatedTag = editedTag.copyWith(
        newName: trimmedName,
        newColor: color ?? editedTag.color,
        lastUpdated: DateTime.now(),
      );

      // Check for duplicate tag names
      final existingTags = await _tagRepository.fetchAllTags();
      if (existingTags.any((tag) =>
          tag.name == updatedTag.name && tag.tagId != updatedTag.tagId)) {
        throw Exception(
            'A tag with the name "${updatedTag.name}" already exists');
      }

      await _tagRepository.updateTag(updatedTagEntity: updatedTag);
    } catch (e) {
      throw Exception('Failed to update tag: $e');
    }
  }

  Future<void> deleteTag({required int tagId}) async {
    try {
      // Delete tag
      await _tagRepository.deleteTag(tagId: tagId);

      // Update tag order
      final currentOrder = await _tagRepository.fetchTagsOrder();
      final updatedOrder = currentOrder.replaceAll(', $tagId', '');
      await _tagRepository.updateTagsOrder(updatedOrder: updatedOrder);
    } catch (e) {
      throw Exception('Failed to delete tag: $e');
    }
  }

  Future<List<TagEntity>> fetchTagsInOrder() async {
    try {
      final tagsOrderString = await _tagRepository.fetchTagsOrder();
      if (tagsOrderString.isEmpty) {
        return [];
      }

      final tagIdsInOrder = tagsOrderString.split(',').map(int.parse).toList();

      final allTagsUnordered = await _tagRepository.fetchAllTags();
      // Create a map for fast lookup of tags by their ID
      final tagMap = {for (var tag in allTagsUnordered) tag.tagId: tag};
      // Arrange tags in the stored order
      final orderedTags = tagIdsInOrder
          .map((id) => tagMap[id])
          .whereType<TagEntity>() // Filters out null values for missing IDs
          .toList();

      return orderedTags;
    } catch (e) {
      throw Exception('Failed to fetch tags in order: $e');
    }
  }

  Future<void> updateTagsOrder({required String updatedOrder}) async {
    await _tagRepository.updateTagsOrder(updatedOrder: updatedOrder);
  }
}
