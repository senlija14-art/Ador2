import 'package:flutter/material.dart';
import 'room_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ador 2 - Live Rooms'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Live Voice Rooms',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _roomCard(context, 'Bangladesh Voice Room', 'BD'),
          _roomCard(context, 'Friendship Room', 'FR'),
          _roomCard(context, 'Music Room', 'MU'),
        ],
      ),
    );
  }

  Widget _roomCard(BuildContext context, String name, String roomId) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.green,
          child: Icon(Icons.mic, color: Colors.white),
        ),
        title: Text(name),
        subtitle: const Text('Live Voice Chat'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => RoomScreen(
                roomId: roomId,
                roomName: name,
              ),
            ),
          );
        },
      ),
    );
  }
}
