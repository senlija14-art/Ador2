import 'package:flutter/material.dart';
import '../services/voice_service.dart';

class RoomScreen extends StatefulWidget {
  final String roomId;
  final String roomName;

  const RoomScreen({
    super.key,
    required this.roomId,
    required this.roomName,
  });

  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  bool joined = false;

  Future<void> toggleRoom() async {
    if (!joined) {
      await VoiceService.joinRoom(widget.roomId);
    } else {
      await VoiceService.leaveRoom();
    }

    setState(() {
      joined = !joined;
    });
  }

  @override
  void dispose() {
    if (joined) {
      VoiceService.leaveRoom();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.roomName)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.mic, size: 70, color: Colors.green),
            const SizedBox(height: 20),
            Text(widget.roomName, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: toggleRoom,
              icon: Icon(joined ? Icons.call_end : Icons.mic),
              label: Text(joined ? 'Leave Room' : 'Join Room'),
            ),
          ],
        ),
      ),
    );
  }
}
