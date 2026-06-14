import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BookingRecommendationScreen extends StatelessWidget {
  const BookingRecommendationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios_new),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Best Match Found', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('Here\'s the best option for your shipment', style: TextStyle(fontSize: 12, color: AppTheme.subTextColor)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            _buildRecommendationCard(),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 56),
                backgroundColor: AppTheme.primaryColor,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Confirm Booking'),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward),
                ],
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text('See Other Options', style: TextStyle(color: AppTheme.primaryColor)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationCard() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recommended Plan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('Best Match', style: TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            SizedBox(height: 16),
            Center(
              child: Image.network(
                'https://img.freepik.com/free-photo/blue-cargo-truck-white-background_123827-23485.jpg?t=st=1718357000~exp=1718360600~hmac=5c6a1b5d1e2f3g4h5i6j7k8l9m0n1o2p3q4r5s6t7u8v9w0x1y2z3',
                height: 120,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.local_shipping, size: 80, color: AppTheme.primaryColor),
              ),
            ),
            SizedBox(height: 16),
            Text('TN 09 AB 1234', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text('Available Now', style: TextStyle(color: Colors.green, fontSize: 12)),
            Divider(height: 32),
            _buildDetailRow('Capacity', '20 Tons'),
            _buildDetailRow('From', 'Chennai Rail Yard'),
            _buildDetailRow('To', 'Hosur Logistics Park'),
            _buildDetailRow('ETA', 'Today, 06:30 PM'),
            _buildDetailRow('Est. Cost', '₹18,500', isPrice: true),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat('Distance', '52 km', Icons.straighten),
                _buildStat('ETA', '1h 45m', Icons.access_time),
                _buildStat('Est. Cost', '₹18,500', Icons.account_balance_wallet_outlined),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isPrice = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: AppTheme.subTextColor, fontSize: 13)),
          Text(
            value,
            style: TextStyle(
              fontWeight: isPrice ? FontWeight.bold : FontWeight.w500,
              fontSize: isPrice ? 16 : 13,
              color: isPrice ? AppTheme.primaryColor : AppTheme.textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 18, color: AppTheme.subTextColor),
        SizedBox(height: 4),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        Text(label, style: TextStyle(color: AppTheme.subTextColor, fontSize: 10)),
      ],
    );
  }
}
