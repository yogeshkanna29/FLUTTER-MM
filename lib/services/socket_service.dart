import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  // Singleton (VERY IMPORTANT)
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  IO.Socket? socket;

  // CONNECT
  void connect(String userId) {
    // prevent multiple connections
    if (socket != null && socket!.connected) {
      print("⚠️ Already connected");
      return;
    }

    socket = IO.io(
      'ws://localhost:5001',
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .enableReconnection() // auto reconnect
          .setReconnectionAttempts(5)
          .setReconnectionDelay(2000)
          .build(),
    );

    socket!.connect();

    socket!.onConnect((_) {
      print("✅ connected");
      socket!.emit("join", userId);
    });

    socket!.onDisconnect((_) {
      print("❌ disconnected");
    });

    socket!.onConnectError((err) {
      print("❌ connection error: $err");
    });
  }

  // SAY HI NOTIFICATION
  void sendSayHi(String name) {
    if (socket == null || !socket!.connected) {
      print("❌ Socket not connected");
      return;
    }

    socket!.emit('sendNotification', {
      "title": "Say Hi 👋",
      "message": "Hello from $name 🟢 Online",
    });
  }

  // SENT PARTNER ALERT
  void sendPartnerAlert(String name) {
    if (socket == null || !socket!.connected) {
      print("❌ Socket not connected");
      return;
    }

    socket!.emit('sendNotification', {
      "title": "Partner Alert!",
      "message": "Partner onboarded successfully - submitted by $name",
    });
  }

  // LISTEN NOTIFICATION
  void onNotification(Function(Map<String, dynamic>) callback) {
    socket?.off("notification");

    socket?.on("notification", (data) {
      if (data is Map<String, dynamic>) {
        callback(data);
      }
    });
  }

  // SEND BULK EMAIL
  void sendBulkEmail(List<String> emails) {
    if (socket == null || !socket!.connected) {
      print("❌ Socket not connected");
      return;
    }

    socket!.emit('sendBulkEmail', {"emails": emails});
  }

  // DISCONNECT (optional)
  void disconnect() {
    socket?.disconnect();
    socket = null;
  }
}
