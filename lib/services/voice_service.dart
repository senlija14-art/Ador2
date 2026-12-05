import 'package:flutter/material.dart';

class VoiceService {
  static bool isConnected = false;

  static Future<void> initialize() async {
    debugPrint('Ador 2 Voice Service Ready');
  }

  static Future<void> joinRoom(String roomId) async {
    debugPrint('Joining room: $roomId');
  }

  static Future<void> leaveRoom() async {
    isConnected = false;
    debugPrint('Leaving room');
  }
}
