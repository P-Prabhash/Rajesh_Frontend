import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';

class NotificationItemModel {
  final String id;
  final String title;
  final String message;
  final String time;
  final String category; // 'sales', 'purchases', 'stock', 'payments', 'pawn'
  bool isRead;

  NotificationItemModel({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.category,
    this.isRead = false,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<NotificationItemModel> _notifications = [
    NotificationItemModel(id: '1', title: 'New Sale Invoice #RJ-INV-1009 Recorded', message: 'Customer Prabhas completed ₹2,75,000.00 UPI payment for 22K Gold Bangle Set.', time: '10 mins ago', category: 'sales'),
    NotificationItemModel(id: '2', title: 'Low Stock Alert: 22K Gold Antique Floral Ring', message: 'Current stock is 0 units (below minimum threshold of 2 units).', time: '1 hour ago', category: 'stock'),
    NotificationItemModel(id: '3', title: 'Bullion Purchase #PUR-VOGUE-1 Recorded', message: 'Supplier Vogue Gems & Bullion inwarded 42.0g Kundan Necklace.', time: '2 hours ago', category: 'purchases'),
    NotificationItemModel(id: '4', title: 'Pawn Loan Due Reminder', message: 'Pawn Loan #PL-8802 interest payment due in 3 days.', time: '5 hours ago', category: 'pawn'),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Central Notification Centre', style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Real-time system alerts for sales, low stock, pawn loan dues, and supplier inward.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    for (final n in _notifications) {
                      n.isRead = true;
                    }
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('All notifications marked as read.')),
                  );
                },
                icon: const Icon(Icons.done_all, color: AppColors.primaryMaroon, size: 18),
                label: Text('Mark All as Read', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryMaroon)),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Notifications List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _notifications.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (ctx, idx) {
              final n = _notifications[idx];
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: n.isRead ? AppColors.cardBackground : AppColors.primaryLight.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.notifications_active_outlined, color: AppColors.primaryMaroon, size: 20),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(n.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 13.5, color: AppColors.textPrimary)),
                              Text(n.time, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textMuted)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(n.message, style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
