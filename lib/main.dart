// lib/main.dart

import 'package:flutter/material.dart';

import 'features/crypto/presentation/screens/trade_screen.dart';
import 'features/forex/di/forex_injection.dart';
import 'features/forex/presentation/pages/forex_screen.dart';
import 'global_imports.dart';
 
var logger = Logger(printer: PrettyPrinter(colors: true, printEmojis: true));

void main() {
  setupInjection(); 
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      home: TradeScreen(),
    );
  }
}
