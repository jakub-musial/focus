import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/features/focus_session/data/models/focus_session_model.dart';
import 'package:myapp/features/focus_session/data/models/focus_session_settings_model.dart';

abstract class FocusSessionRemoteDatasource {
  // FocusSession
  Future<void> addRemoteFocusSession(
      {required FocusSessionModel focusSessionModel, required String userId});
  Future<void> updateRemoteFocusSession(
      {required FocusSessionModel updatedFocusSessionModel,
      required String userId});

  // FocusSessionSettings
  Future<void> updateRemoteFocusSessionSettings(
      {required FocusSessionSettingsModel updatedSettingsModel,
      required String userId});
}

class FocusSessionFirestoreDatasourceImpl
    implements FocusSessionRemoteDatasource {
  final FirebaseFirestore _firestore;

  FocusSessionFirestoreDatasourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  // Helper to get the focus sessions collection for the user
  CollectionReference<Map<String, dynamic>> _focusSessionsCollection(
          String userId) =>
      _firestore.collection('users').doc(userId).collection('FocusSessions');

  // Helper to get the focus session settings document for the user
  DocumentReference<Map<String, dynamic>> _focusSessionSettingsDocument(
          String userId) =>
      _firestore
          .collection('users')
          .doc(userId)
          .collection('Settings')
          .doc('FocusSessionSettings');

  @override
  Future<void> addRemoteFocusSession(
      {required FocusSessionModel focusSessionModel,
      required String userId}) async {
    try {
      await _focusSessionsCollection(userId)
          .doc(focusSessionModel.focusSessionId.toString())
          .set(focusSessionModel.toJson());
    } catch (e) {
      throw Exception('Failed to add remote focus session: $e');
    }
  }

  @override
  Future<void> updateRemoteFocusSession(
      {required FocusSessionModel updatedFocusSessionModel,
      required String userId}) async {
    try {
      await _focusSessionsCollection(userId)
          .doc(updatedFocusSessionModel.focusSessionId.toString())
          .update(updatedFocusSessionModel.toJson());
    } catch (e) {
      throw Exception('Failed to update remote focus session: $e');
    }
  }

  @override
  Future<void> updateRemoteFocusSessionSettings(
      {required FocusSessionSettingsModel updatedSettingsModel,
      required String userId}) async {
    try {
      await _focusSessionSettingsDocument(userId)
          .set(updatedSettingsModel.toJson());
    } catch (e) {
      throw Exception('Failed to update remote focus session settings: $e');
    }
  }
}
