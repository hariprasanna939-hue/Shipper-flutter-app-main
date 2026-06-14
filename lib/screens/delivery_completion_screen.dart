import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DeliveryCompletionScreen extends StatelessWidget {
  const DeliveryCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    SizedBox(height: 40),
                    _buildSuccessHeader(),
                    SizedBox(height: 40),
                    _buildReceiptCard(),
                    SizedBox(height: 24),
                    _buildProofOfDelivery(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 56)),
                child: Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle),
              child: Icon(Icons.check, color: Colors.white, size: 40),
            ),
            // Dummy confetti points
            ...List.generate(8, (index) => Positioned(
              left: 40 + 60 * (index % 2 == 0 ? 1 : -1) * (index / 4),
              top: 40 + 60 * (index < 4 ? 1 : -1) * (index % 2 == 0 ? 1 : 0.5),
              child: Icon(Icons.circle, size: 6, color: [Colors.blue, Colors.orange, Colors.pink, Colors.yellow][index % 4]),
            )),
          ],
        ),
        SizedBox(height: 24),
        Text('Delivery Successful!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text('Shipment has been delivered successfully.', style: TextStyle(color: AppTheme.subTextColor, fontSize: 13), textAlign: TextAlign.center),
      ],
    );
  }

  Widget _buildReceiptCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.grey[100]!)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Delivery Receipt', style: TextStyle(fontWeight: FontWeight.bold)),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                  child: Text('Delivered', style: TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            Divider(height: 32),
            _buildInfoRow('Shipment ID', 'TN 09 AB 1234'),
            _buildInfoRow('Delivered To', 'Hosur Logistics Park'),
            _buildInfoRow('Delivered Time', '15 May 2025, 08:15 PM'),
            _buildInfoRow('Received By', 'S. Mahesh Kumar', isLast: true),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: AppTheme.subTextColor, fontSize: 12)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProofOfDelivery() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Proof of Delivery', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        SizedBox(height: 12),
        Row(
          children: [
            _buildImagePlaceholder(),
            SizedBox(width: 12),
            _buildImagePlaceholder(),
            SizedBox(width: 12),
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.search, color: AppTheme.subTextColor),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: 100,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(
          image: NetworkImage('https://img.freepik.com/free-photo/industrial-warehouse-with-metal-coils_123827-23486.jpg?t=st=1718358000~exp=1718361600~hmac=a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6'),
          fit: BoxFit.cover,
          onError: (e, s) => {},
        ),
      ),
      child: Icon(Icons.image, color: Colors.white70),
    );
  }
}
