
import 'dart:async';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../models/forex_price_model.dart';

class ForexWebSocketDataSource {
  final String url; 
  WebSocketChannel? channel;
  final controller = StreamController<ForexPriceModel>.broadcast();

  ForexWebSocketDataSource({required this.url});

  void connect() {
    channel = WebSocketChannel.connect(Uri.parse(url));

    channel!.stream.listen(
      (rawData) {
        final model = ForexPriceModel.fromRawString(rawData as String); // String to Model
        controller.add(model); // Add data to the stream
      },
      onError: (error) => controller.addError(error),
      onDone: () => disconnect(),
    );
  }

  Stream<ForexPriceModel> get priceStream => controller.stream; // Get the stream

  void disconnect() {
    channel?.sink.close(); // important to close the channel
    if (!controller.isClosed) controller.close(); // important to close the controller
  }
}