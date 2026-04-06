import 'dart:async';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../model/Trade_model.dart';

class TradeRemoteDataSource {
  final String url;
  WebSocketChannel? channel;
  final controller = StreamController<TradeModel>.broadcast();

  TradeRemoteDataSource({required this.url});

  void connect() {
    channel = WebSocketChannel.connect(Uri.parse(url));

    channel!.stream.listen(
      (rawData) {
        try {
          final trade = TradeModel.fromRaw(rawData);
          controller.add(trade);
        } catch (e) {
          controller.addError("Parsing error: $e");
        }
      },
      onError: (error) {
        controller.addError(error);
        reconnect();
      },
      onDone: () {
        disconnect();
      },
    );
  }

  Stream<TradeModel> get stream => controller.stream;


  void reconnect() {
    if (!controller.isClosed) {
      Future.delayed(const Duration(seconds: 2), () {
        if (!controller.isClosed) {
          connect();
        }
      });
    }
  }

  void disconnect() {
    channel?.sink.close();
    if (!controller.isClosed) {
      controller.close();
    }
  }
}