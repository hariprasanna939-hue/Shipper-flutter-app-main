import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OperationsTimelineScreen extends StatelessWidget {
  const OperationsTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Shipment Timeline', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('TN 09 AB 1234', style: TextStyle(fontSize: 12, color: AppTheme.subTextColor)),
          ],
        ),
        actions: [
          IconButton(icon: Icon(Icons.notifications_none), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          _buildTimelineItem('Booking Confirmed', '15 May 2025, 09:45 AM', true, true),
          _buildTimelineItem('Truck Assigned', '15 May 2025, 09:50 AM', true, true),
          _buildTimelineItem('Driver Accepted', '15 May 2025, 10:05 AM', true, true),
          _buildTimelineItem('Picked Up', 'Chennai Rail Yard\n15 May 2025, 10:20 AM', true, true),
          _buildSpecialTimelineItem('In Transit', '15 May 2025, 10:45 AM', true),
          _buildTimelineItem('Arriving at Warehouse', 'ETA Today, 06:30 PM', false, false),
          _buildTimelineItem('Delivered', 'Pending', false, false, isLast: true),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(String title, String time, bool isCompleted, bool isPast, {bool isLast = false}) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isCompleted ? Colors.green : Colors.white,
                  border: Border.all(color: isCompleted ? Colors.green : Colors.grey[300]!, width: 2),
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isPast ? Colors.green : Colors.grey[200],
                  ),
                ),
            ],
          ),
          SizedBox(width: 20),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isCompleted ? AppTheme.textColor : AppTheme.subTextColor)),
                  SizedBox(height: 4),
                  Text(time, style: TextStyle(fontSize: 12, color: AppTheme.subTextColor)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialTimelineItem(String title, String time, bool isCurrent) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Container(
                  width: 2,
                  color: Colors.grey[200],
                ),
              ),
            ],
          ),
          SizedBox(width: 20),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.primaryColor.withOpacity(0.1)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.primaryColor)),
                        SizedBox(height: 4),
                        Text(time, style: TextStyle(fontSize: 12, color: AppTheme.subTextColor)),
                      ],
                    ),
                    Icon(Icons.local_shipping, color: AppTheme.primaryColor),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
