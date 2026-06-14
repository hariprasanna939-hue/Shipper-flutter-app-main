import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DriverDashboardScreen extends StatelessWidget {
  const DriverDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=ramesh'),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ramesh Kumar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 14),
                    Text(' 4.8 (230 trips)', style: TextStyle(fontSize: 12, color: AppTheme.subTextColor)),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: Icon(Icons.notifications_none), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            _buildAvailabilityCard(),
            SizedBox(height: 24),
            _buildCurrentTripCard(),
            SizedBox(height: 24),
            _buildProgressCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailabilityCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Availability', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Text('You are Online', style: TextStyle(color: Colors.green, fontSize: 12)),
            ],
          ),
          Switch(value: true, onChanged: (v) {}, activeColor: Colors.green),
        ],
      ),
    );
  }

  Widget _buildCurrentTripCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Current Trip', style: TextStyle(color: AppTheme.subTextColor, fontSize: 12)),
                    Text('TN 09 AB 1234', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text('Steel Coil • 20 Tons', style: TextStyle(color: AppTheme.subTextColor, fontSize: 12)),
                  ],
                ),
                Icon(Icons.local_shipping, color: AppTheme.primaryColor),
              ],
            ),
            SizedBox(height: 24),
            _buildTimelineEntry('Chennai Rail Yard', '06:30 PM', true),
            _buildTimelineEntry('Hosur Logistics Park', '08:15 PM', false),
            Divider(height: 32),
            Center(
              child: TextButton(
                onPressed: () {},
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('View Trip Details', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                    Icon(Icons.arrow_forward, size: 16, color: AppTheme.primaryColor),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineEntry(String location, String time, bool isFirst) {
    return Row(
      children: [
        Column(
          children: [
            Icon(Icons.circle, color: isFirst ? Colors.green : AppTheme.primaryColor, size: 12),
            if (isFirst) Container(width: 2, height: 30, color: Colors.grey[200]),
          ],
        ),
        SizedBox(width: 12),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  location,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text(time, style: TextStyle(color: AppTheme.subTextColor, fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Today\'s Progress', style: TextStyle(fontWeight: FontWeight.bold)),
              Icon(Icons.arrow_forward_ios, size: 14, color: AppTheme.subTextColor),
            ],
          ),
          SizedBox(height: 8),
          Text('2 of 3 Deliveries Completed', style: TextStyle(color: AppTheme.subTextColor, fontSize: 12)),
          SizedBox(height: 16),
          LinearProgressIndicator(
            value: 0.66,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
            borderRadius: BorderRadius.circular(10),
            minHeight: 8,
          ),
        ],
      ),
    );
  }
}
