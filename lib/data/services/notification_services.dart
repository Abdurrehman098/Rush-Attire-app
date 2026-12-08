
import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationService {
  final FirebaseFirestore _firestore;

  NotificationService({
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _notifications(
      String userId,
      ) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('notifications');
  }

  // Get Notifications
  Stream<QuerySnapshot<Map<String, dynamic>>> getNotifications(
      String userId,
      ) {
    return _notifications(userId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // Add Notification
  Future<void> addNotification({
    required String userId,
    required String title,
    required String message,
    required String type,
  }) async {
    await _notifications(userId).add({
      'title': title,
      'message': message,
      'type': type,
      'isRead': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Mark as Read
  Future<void> markAsRead({
    required String userId,
    required String notificationId,
  }) async {
    await _notifications(userId)
        .doc(notificationId)
        .update({
      'isRead': true,
    });
  }

  // Delete Notification
  Future<void> deleteNotification({
    required String userId,
    required String notificationId,
  }) async {
    await _notifications(userId)
        .doc(notificationId)
        .delete();
  }
}
