import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class WarehouseDashboardScreen extends StatelessWidget {
  const WarehouseDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text('Hosur Logistics Park', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Icon(Icons.keyboard_arrow_down),
          ],
        ),
        actions: [
          IconButton(icon: Icon(Icons.notifications_none), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: _buildMetricCard('Capacity Utilization', '72%', 'Used\n72 / 100 Tons', 0.72)),
                SizedBox(width: 16),
                Expanded(child: _buildMetricCard('Dock Availability', '06', 'Available\nof 12 Docks', 0.5)),
              ],
            ),
            SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Incoming Shipments',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('View All', style: TextStyle(color: AppTheme.primaryColor, fontSize: 12)),
                ),
              ],
            ),
            SizedBox(height: 16),
            _buildShipmentItem('TN 09 AB 1234', 'Steel Coil • 20 Tons', 'Today, 06:30 PM', 'In Transit', Colors.green),
            _buildShipmentItem('KA 01 CD 5678', 'Cement Bags • 18 Tons', 'Tomorrow, 07:00 AM', 'Scheduled', Colors.orange),
            _buildShipmentItem('KA 05 EF 9012', 'Electrical Goods • 15 Tons', 'Tomorrow, 11:30 AM', 'Scheduled', Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, String subtitle, double progress) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 10, color: AppTheme.subTextColor, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      Text(subtitle, style: TextStyle(fontSize: 10, color: AppTheme.subTextColor)),
                    ],
                  ),
                ),
                SizedBox(width: 8),
                SizedBox(
                  width: 40,
                  height: 40,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 4,
                    backgroundColor: Colors.grey[100],
                    valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShipmentItem(String id, String details, String time, String status, Color statusColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.inventory_2_outlined, color: AppTheme.subTextColor, size: 20),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(id, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(details, style: TextStyle(color: AppTheme.subTextColor, fontSize: 11)),
                Text(time, style: TextStyle(color: AppTheme.subTextColor, fontSize: 11, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Text(status, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
