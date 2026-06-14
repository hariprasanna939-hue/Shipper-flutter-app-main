import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ChatBookingScreen extends StatelessWidget {
  const ChatBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
            child: Icon(Icons.smart_toy, color: AppTheme.primaryColor, size: 20),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('RailSync AI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('Freight Booking Assistant', style: TextStyle(fontSize: 12, color: AppTheme.subTextColor)),
          ],
        ),
        actions: [
          IconButton(icon: Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16),
              children: [
                _buildMessage(
                  true,
                  '20 tons steel coil at Chennai rail yard, need it in Hosur warehouse today evening.',
                  '09:41 AM',
                ),
                SizedBox(height: 16),
                _buildMessage(
                  false,
                  'Got it! What is the exact destination warehouse in Hosur?',
                  '09:41 AM',
                ),
              ],
            ),
          ),
          _buildSuggestions(),
          _buildInput(),
        ],
      ),
    );
  }

  Widget _buildMessage(bool isUser, String text, String time) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(16),
            constraints: BoxConstraints(maxWidth: 300),
            decoration: BoxDecoration(
              color: isUser ? AppTheme.primaryColor : Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: isUser ? Radius.circular(16) : Radius.circular(0),
                bottomRight: isUser ? Radius.circular(0) : Radius.circular(16),
              ),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 4)),
              ],
            ),
            child: Text(
              text,
              style: TextStyle(
                color: isUser ? Colors.white : AppTheme.textColor,
                fontSize: 14,
              ),
            ),
          ),
          SizedBox(height: 4),
          Text(time, style: TextStyle(fontSize: 10, color: AppTheme.subTextColor)),
        ],
      ),
    );
  }

  Widget _buildSuggestions() {
    final suggestions = ['Hosur Logistics Park', 'Hosur Main Warehouse', 'Hosur Industrial Hub'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Wrap(
        spacing: 8,
        children: suggestions.map((s) => ActionChip(
          label: Text(s, style: TextStyle(fontSize: 12)),
          onPressed: () {},
          backgroundColor: Colors.white,
          side: BorderSide(color: Colors.black12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        )).toList(),
      ),
    );
  }

  Widget _buildInput() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, -4))],
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(color: Colors.black12, shape: BoxShape.circle),
            child: IconButton(icon: Icon(Icons.add, color: Colors.black54), onPressed: () {}),
          ),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Ask anything...',
                border: InputBorder.none,
                hintStyle: TextStyle(color: AppTheme.subTextColor),
              ),
            ),
          ),
          IconButton(icon: Icon(Icons.mic_none, color: AppTheme.primaryColor), onPressed: () {}),
          Container(
            decoration: BoxDecoration(color: AppTheme.primaryColor, shape: BoxShape.circle),
            child: IconButton(icon: Icon(Icons.arrow_upward, color: Colors.white), onPressed: () {}),
          ),
        ],
      ),
    );
  }
}
