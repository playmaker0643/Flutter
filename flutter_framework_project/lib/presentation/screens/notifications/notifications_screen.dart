import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';
import '../../widgets/cards/app_card.dart';
import '../../widgets/feedback/app_loading.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_NotificationItem> _notifications = [
    _NotificationItem(
      id: '1',
      title: 'Welcome to Flutter Framework',
      message: 'Thank you for joining us! Get started by exploring the features.',
      time: DateTime.now().subtract(const Duration(minutes: 5)),
      type: NotificationType.welcome,
      isRead: false,
    ),
    _NotificationItem(
      id: '2',
      title: 'New Update Available',
      message: 'Version 1.1.0 is now available with new features and improvements.',
      time: DateTime.now().subtract(const Duration(hours: 2)),
      type: NotificationType.update,
      isRead: false,
    ),
    _NotificationItem(
      id: '3',
      title: 'Task Completed',
      message: 'Your project "Setup Flutter" has been completed successfully.',
      time: DateTime.now().subtract(const Duration(hours: 5)),
      type: NotificationType.success,
      isRead: true,
    ),
    _NotificationItem(
      id: '4',
      title: 'Security Alert',
      message: 'New login detected from Chrome on Windows.',
      time: DateTime.now().subtract(const Duration(days: 1)),
      type: NotificationType.warning,
      isRead: true,
    ),
    _NotificationItem(
      id: '5',
      title: 'Payment Successful',
      message: 'Your subscription has been renewed successfully.',
      time: DateTime.now().subtract(const Duration(days: 2)),
      type: NotificationType.success,
      isRead: true,
    ),
    _NotificationItem(
      id: '6',
      title: 'New Feature',
      message: 'Dark mode is now available! Try it out in settings.',
      time: DateTime.now().subtract(const Duration(days: 3)),
      type: NotificationType.info,
      isRead: true,
    ),
  ];

  void _markAsRead(String id) {
    setState(() {
      final index = _notifications.indexWhere((n) => n.id == id);
      if (index != -1) {
        _notifications[index] = _notifications[index].copyWith(isRead: true);
      }
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (var i = 0; i < _notifications.length; i++) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    });
  }

  void _deleteNotification(String id) {
    setState(() {
      _notifications.removeWhere((n) => n.id == id);
    });
  }

  void _clearAll() {
    setState(() {
      _notifications.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unreadCount = _notifications.where((n) => !n.isRead).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (_notifications.isNotEmpty) ...[
            TextButton(
              onPressed: _markAllAsRead,
              child: Text(
                'Mark all read',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'clear') {
                  _clearAll();
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'clear',
                  child: Text('Clear all'),
                ),
              ],
            ),
          ],
        ],
      ),
      body: _notifications.isEmpty
          ? AppEmptyState(
              title: 'No Notifications',
              subtitle: 'You\'re all caught up! Check back later for updates.',
              icon: Icons.notifications_none_outlined,
            )
          : ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: _NotificationCard(
                    notification: notification,
                    onTap: () => _markAsRead(notification.id),
                    onDismiss: () => _deleteNotification(notification.id),
                  ),
                );
              },
            ),
    );
  }
}

enum NotificationType {
  welcome,
  update,
  success,
  warning,
  error,
  info,
}

class _NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime time;
  final NotificationType type;
  final bool isRead;

  _NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.isRead,
  });

  _NotificationItem copyWith({
    String? id,
    String? title,
    String? message,
    DateTime? time,
    NotificationType? type,
    bool? isRead,
  }) {
    return _NotificationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      time: time ?? this.time,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final _NotificationItem notification;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  const _NotificationCard({
    required this.notification,
    required this.onTap,
    required this.onDismiss,
  });

  Color _getTypeColor() {
    switch (notification.type) {
      case NotificationType.welcome:
        return AppColors.primary;
      case NotificationType.update:
        return AppColors.accent;
      case NotificationType.success:
        return AppColors.success;
      case NotificationType.warning:
        return AppColors.warning;
      case NotificationType.error:
        return AppColors.error;
      case NotificationType.info:
        return AppColors.info;
    }
  }

  IconData _getTypeIcon() {
    switch (notification.type) {
      case NotificationType.welcome:
        return Icons.waving_hand;
      case NotificationType.update:
        return Icons.system_update;
      case NotificationType.success:
        return Icons.check_circle;
      case NotificationType.warning:
        return Icons.warning;
      case NotificationType.error:
        return Icons.error;
      case NotificationType.info:
        return Icons.info;
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);

    if (diff.inMinutes < 1) {
      return 'Just now';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}d ago';
    } else {
      return '${time.day}/${time.month}/${time.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _getTypeColor();

    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      background: Container(
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(16.r),
        ),
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20.w),
        child: Icon(
          Icons.delete_outline,
          color: Colors.white,
          size: 28.w,
        ),
      ),
      onDismissed: (_) => onDismiss(),
      child: AppCard.filled(
        onTap: onTap,
        padding: EdgeInsets.all(16.w),
        backgroundColor: notification.isRead
            ? null
            : color.withOpacity(0.05),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                _getTypeIcon(),
                color: color,
                size: 24.w,
              ),
            ),
            SizedBox(width: 16.w),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (!notification.isRead)
                        Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    notification.message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    _formatTime(notification.time),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
