import '../model/notification_model.dart';
import '../services/notification_services.dart';

class NotificationRepository {
  final NotificationService _service;

  NotificationRepository({
    NotificationService? service,
  }) : _service = service ?? NotificationService();

  // Get Notifications
  Stream<List<NotificationModel>> getNotifications(
      String userId,
      ) {
    return _service.getNotifications(userId).map((snapshot) {
      return snapshot.docs.map((doc) {
        return NotificationModel.fromMap(
          doc.id,
          doc.data(),
        );
      }).toList();
    });
  }

  // Add Notification
  Future<void> addNotification({
    required String userId,
    required String title,
    required String message,
    required String type,
  }) {
    return _service.addNotification(
      userId: userId,
      title: title,
      message: message,
      type: type,
    );
  }

  // Mark as Read
  Future<void> markAsRead({
    required String userId,
    required String notificationId,
  }) {
    return _service.markAsRead(
      userId: userId,
      notificationId: notificationId,
    );
  }

  // Delete Notification
  Future<void> deleteNotification({
    required String userId,
    required String notificationId,
  }) {
    return _service.deleteNotification(
      userId: userId,
      notificationId: notificationId,
    );
  }
}
