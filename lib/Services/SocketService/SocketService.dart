import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:flutter/foundation.dart';

class SocketService {
  static final SocketService _instance = SocketService._internal();
  late IO.Socket _socket;

  factory SocketService() => _instance;

  SocketService._internal();

  void connect({required int userId}) {
    _socket = IO.io(
      'http://YOUR_SERVER:PORT', // Replace with real server
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setQuery({'user_id': userId.toString()})
          .enableAutoConnect()
          .build(),
    );

    _socket.onConnect((_) {
      debugPrint("✅ Connected to socket server");
    });

    _socket.onDisconnect((_) {
      debugPrint("❌ Disconnected from socket server");
    });

    _socket.onError((err) {
      debugPrint("⚠️ Socket error: $err");
    });
  }

  void sendMessage(Map<String, dynamic> messageData) {
    _socket.emit('send_message', messageData);
  }

  void onNewMessage(Function(dynamic) callback) {
    _socket.on('receive_message', callback);
  }

  void disconnect() {
    _socket.disconnect();
  }
}
