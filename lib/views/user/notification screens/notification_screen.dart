import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/strings.dart';

import '../../../../providers/notification_provider.dart';
import '../../../core/constants/app_colors.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  String _getDate(DateTime? date) {
    if (date == null) return '';

    if (DateUtils.isSameDay(date, DateTime.now())) {
      return 'Now';
    }

    return '${date.day.toString().padLeft(2, '0')} / '
        '${date.month.toString().padLeft(2, '0')} / '
        '${date.year}';
  }

  // Firebase Time
  String _getTime(DateTime? date) {
    if (date == null) return '';

    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour >= 12 ? 'pm' : 'am';

    return '$hour:$minute $period';
  }

  // Notification Icon
  Widget _getIcon(String type) {
    switch (type) {
      case 'order':
        return Image.asset(
          "$iconAssets/notification_logo.png",
          width: 24,
          height: 24,
          color: primary1Color,
        );

      case 'delivered':
        return Image.asset(
          "$iconAssets/notification_logo.png",
          width: 24,
          height: 24,
          color: primary1Color,
        );
      case 'wishlist':
        return Image.asset(
          "$iconAssets/notification_logo.png",
          width: 24,
          height: 24,
          color: primary1Color,
        );

      case 'cancelled':
        return Image.asset(
          "$iconAssets/notification_logo.png",
          width: 24,
          height: 24,
          color: primary1Color,
        );

      default:
        return Image.asset(
          "$iconAssets/notification_logo.png",
          width: 24,
          height: 24,
          color: primary1Color,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.maybePop(context),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFEDEC),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 18,
                        color: primaryColor,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Text(
                    'Notification',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Consumer<NotificationProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(color: primaryColor),
                    );
                  }

                  if (provider.error != null) {
                    return Center(
                      child: Text(
                        provider.error!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.w400
                        ),
                      ),
                    );
                  }

                  final notifications = provider.notifications;

                  if (notifications.isEmpty) {
                    return const Center(
                      child: Text(
                        'No notifications yet',
                        style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400, color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      final notification = notifications[index];

                      final currentDate = _getDate(notification.createdAt);

                      final previousDate = index > 0
                          ? _getDate(notifications[index - 1].createdAt)
                          : null;

                      final showDate =
                          index == 0 || currentDate != previousDate;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (showDate) ...[
                            const SizedBox(height: 2),

                            Text(
                              currentDate,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),

                            const SizedBox(height: 10),
                          ],

                          GestureDetector(
                            onTap: () {
                              if (!notification.isRead) {
                                provider.markAsRead(notification.id);
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFEFEDEC),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: _getIcon(notification.type),
                                  ),

                                  const SizedBox(width: 10),

                                  // Message
                                  Expanded(
                                    child: Text(
                                      notification.message,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.35,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 6),

                                  // Firebase Time
                                  Text(
                                    _getTime(notification.createdAt),
                                    style: const TextStyle(
                                      fontSize: 7,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
