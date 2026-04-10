import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/features/tag/data/models/tag_model.dart';
import 'package:myapp/features/tag/data/models/tags_order_model.dart';

abstract class TagRemoteDatasource {
  // Tags
  Future<void> addRemoteTag({required TagModel tag, required String userId});
  Future<void> updateRemoteTag(
      {required TagModel updatedTag, required String userId});
  Future<void> deleteRemoteTag({required int tagId, required String userId});

  // TagsOrder
  Future<void> updateTagsOrder(
      {required TagsOrderModel updatedTagsOrderModel, required String userId});
}

class TagFirestoreDatasourceImpl implements TagRemoteDatasource {
  final FirebaseFirestore _firestore;

  TagFirestoreDatasourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  // Helper to get the tags collection for the user
  CollectionReference<Map<String, dynamic>> _tagsCollection(String userId) =>
      _firestore.collection('users').doc(userId).collection('Tags');

  // Helper to get the tags order document for the user
  DocumentReference<Map<String, dynamic>> _tagsOrderDocument(String userId) =>
      _firestore
          .collection('users')
          .doc(userId)
          .collection('Settings')
          .doc('TagsOrder');

  @override
  Future<void> addRemoteTag(
      {required TagModel tag, required String userId}) async {
    try {
      await _tagsCollection(userId).doc(tag.tagId.toString()).set(tag.toJson());
    } catch (e) {
      throw Exception('Failed to add remote tag: $e');
    }
  }

  @override
  Future<void> updateRemoteTag(
      {required TagModel updatedTag, required String userId}) async {
    try {
      await _tagsCollection(userId)
          .doc(updatedTag.tagId.toString())
          .update(updatedTag.toJson());
    } catch (e) {
      throw Exception('Failed to update remote tag: $e');
    }
  }

  @override
  Future<void> deleteRemoteTag(
      {required int tagId, required String userId}) async {
    try {
      await _tagsCollection(userId).doc(tagId.toString()).delete();
    } catch (e) {
      throw Exception('Failed to delete remote tag: $e');
    }
  }

  @override
  Future<void> updateTagsOrder(
      {required TagsOrderModel updatedTagsOrderModel,
      required String userId}) async {
    try {
      await _tagsOrderDocument(userId).set(updatedTagsOrderModel.toJson());
    } catch (e) {
      throw Exception('Failed to update remote tags order: $e');
    }
  }
}
