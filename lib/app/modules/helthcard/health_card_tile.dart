import 'package:flutter/material.dart';
import 'health_card_model.dart';

class HealthCardTile extends StatelessWidget {
  final HealthCardModel model;

  const HealthCardTile({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text("SMI HealthCard", style: TextStyle(fontSize: 18, color: Colors.teal, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  CircleAvatar(
                    radius: 32,
                    backgroundImage: model.imageUrl.isNotEmpty
                        ? NetworkImage(model.imageUrl)
                        : const AssetImage("assets/images/placeholder.png") as ImageProvider,
                  ),
                  const SizedBox(height: 12),
                  _buildRow("Card No :", model.cardNo, Colors.red),
                  _buildRow("Name :", model.studentName, Colors.red),
                  _buildRow("Address :", model.address, Colors.red),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildButton("Search Associate Hospitals", Icons.search),
          const SizedBox(height: 12),
          _buildButton("Terms & Conditions", Icons.file_copy),
        ],
      ),
    );
  }

  Widget _buildRow(String title, String value, Color valueColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(value, style: TextStyle(color: valueColor)),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String title, IconData icon) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white),
      label: Text(title),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        backgroundColor: Colors.indigo,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
