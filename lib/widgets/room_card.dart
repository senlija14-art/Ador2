import 'package:flutter/material.dart';

class RoomCard extends StatelessWidget {
  final String roomName;
  final String subtitle;
  final VoidCallback onTap;

  const RoomCard({
    super.key,
    required this.roomName,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.green,
          child: Icon(Icons.mic, color: Colors.white),
        ),
        title: Text(roomName),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
