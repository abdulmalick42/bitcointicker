import 'package:flutter/material.dart';
import 'screens/price_screen.dart';

void main() => runApp(BitcoinTickerApp());

class BitcoinTickerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bitcoin Ticker',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.lightBlue,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: PriceScreen(),
    );
  }
}
