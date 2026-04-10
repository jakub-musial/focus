import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:myapp/features/tag/domain/entities/tag_entity.dart';
import 'package:myapp/features/tag/domain/usecases/tag_usecases.dart';

part 'tag_state.dart';

class TagCubit extends Cubit<TagState> {
  final TagUsecases _tagUsecases;

  TagCubit({required TagUsecases tagUsecases})
      : _tagUsecases = tagUsecases,
        super(TagInitial());

  Future<void> fetchAllTags() async {
    try {
      final tags = await _tagUsecases.fetchAllTags();
      emit(TagsLoaded(tags));
    } catch (e) {
      emit(TagError("Failed to get tags: $e"));
    }
  }

  Future<void> addTag({required String name, required Color color}) async {
    try {
      await _tagUsecases.addTag(name: name, color: color);
      emit(TagAdded());
      await fetchTagsInOrder();
    } on Exception catch (e) {
      if (e.toString().contains('A tag with the name')) {
        emit(TagErrorDuplicate(name));
        await fetchTagsInOrder();
      } else {
        // Handle other exceptions
        emit(TagError("Failed to add tag: $e"));
      }
    }
  }

  Future<void> updateTag(
      {required int tagId, String? name, Color? color}) async {
    try {
      await _tagUsecases.updateTag(tagId: tagId, name: name, color: color);
      emit(TagUpdated());
      await fetchTagsInOrder();
    } on Exception catch (e) {
      if (e.toString().contains('A tag with the name')) {
        emit(TagErrorDuplicate(name!));
        await fetchTagsInOrder();
      } else {
        emit(TagError("Failed to add tag: $e"));
      }
    }
  }

  Future<void> deleteTag({required int tagId}) async {
    try {
      await _tagUsecases.deleteTag(tagId: tagId);
      await fetchTagsInOrder();
    } catch (e) {
      emit(TagError("Failed to delete tag: $e"));
    }
  }

  Future<void> fetchTagById({required int? tagId}) async {
    try {
      final tag = await _tagUsecases.fetchTagById(tagId: tagId);
      emit(TagLoadedById(tag));
    } catch (e) {
      emit(TagError("Failed to get tag by id: $e"));
    }
  }

  Future<void> fetchTagsInOrder() async {
    try {
      final tags = await _tagUsecases.fetchTagsInOrder();
      emit(TagsLoaded(tags));
    } catch (e) {
      emit(TagError("Failed to get tags in order: $e"));
    }
  }

  Future<void> updateTagsOrder({required String updatedOrder}) async {
    try {
      await _tagUsecases.updateTagsOrder(updatedOrder: updatedOrder);
      await fetchTagsInOrder();
    } catch (e) {
      emit(TagError("Failed to update tags order: $e"));
    }
  }
}
