import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.arrow_back_ios_new, size: 16, color: AppTheme.textColor),
          ),
        ),
      ),
      body: Stack(
        children: [
          _buildMapPlaceholder(),
          _buildTrackingCard(),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      color: Color(0xFFE5E5E5),
      child: Center(
        child: Stack(
          children: [
            // Dummy route line
            CustomPaint(
              size: Size(double.infinity, double.infinity),
              painter: RoutePainter(),
            ),
            // Location points
            Positioned(
              top: 150,
              left: 50,
              child: _buildLocationPin('Chennai Rail Yard', 'Departed 06:30 PM'),
            ),
            Positioned(
              bottom: 300,
              right: 80,
              child: _buildLocationPin('Hosur Logistics Park', 'ETA 08:15 PM', isEta: true),
            ),
            // Moving truck
            Positioned(
              top: 300,
              left: 150,
              child: Icon(Icons.local_shipping, color: AppTheme.primaryColor, size: 40),
            ),
            // Live indicator
            Positioned(
              top: 100,
              right: 20,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Row(
                  children: [
                    Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                    SizedBox(width: 8),
                    Text('Live', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationPin(String name, String time, {bool isEta = false}) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              Text(time, style: TextStyle(color: AppTheme.subTextColor, fontSize: 10)),
            ],
          ),
        ),
        Icon(Icons.location_on, color: isEta ? Colors.red : Colors.green),
      ],
    );
  }

  Widget _buildTrackingCard() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: EdgeInsets.all(20),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppTheme.primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: Icon(Icons.local_shipping, color: AppTheme.primaryColor),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('TN 09 AB 1234', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('Steel Coil • 20 Tons', style: TextStyle(color: AppTheme.subTextColor, fontSize: 12)),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: Text('In Transit', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildProgressStep('Picked Up', true),
                _buildProgressStep('In Transit', true),
                _buildProgressStep('Arriving', false),
                _buildProgressStep('Delivered', false),
              ],
            ),
            Divider(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ETA', style: TextStyle(color: AppTheme.subTextColor, fontSize: 12)),
                    Text('08:15 PM', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Time Remaining', style: TextStyle(color: AppTheme.subTextColor, fontSize: 12)),
                    Text('48 min', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressStep(String label, bool isDone) {
    return Column(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: isDone ? AppTheme.primaryColor : Colors.grey[300], shape: BoxShape.circle),
        ),
        SizedBox(height: 8),
        Text(label, style: TextStyle(color: isDone ? AppTheme.textColor : AppTheme.subTextColor, fontSize: 10, fontWeight: isDone ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }
}

class RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.primaryColor
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(60, 180)
      ..quadraticBezierTo(size.width / 2, size.height / 2, size.width - 100, size.height - 350);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
