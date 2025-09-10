import 'dart:io' show Platform;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../services/coin_data.dart';
import '../components/bitcoin_card.dart';

class PriceScreen extends StatefulWidget {
  @override
  _PriceScreenState createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  String selectedCurrency = 'USD';
  Map<String, String> coinValues = {};
  bool isWaiting = false;

  @override
  void initState() {
    super.initState();
    getData();
  }

  void getData() async {
    isWaiting = true;
    setState(() {});
    try {
      Map<String, String> data = await CoinData().getCoinData(selectedCurrency);
      setState(() {
        coinValues = data;
        isWaiting = false;
      });
    } catch (e) {
      setState(() {
        isWaiting = false;
      });
      print(e);
    }
  }

  DropdownButton<String> androidDropdown() {
    List<DropdownMenuItem<String>> dropdownItems = [];
    for (String currency in currenciesList) {
      dropdownItems.add(
        DropdownMenuItem(
          child: Text(
            currency,
            style: TextStyle(color: Colors.white), // White text
          ),
          value: currency,
        ),
      );
    }

    return DropdownButton<String>(
      dropdownColor: Colors.lightBlue, // Light blue background
      value: selectedCurrency,
      items: dropdownItems,
      onChanged: (value) {
        if (value == null) return;
        setState(() {
          selectedCurrency = value;
        });
        getData();
      },
    );
  }

  CupertinoPicker iOSPicker() {
    List<Text> pickerItems = [];
    for (String currency in currenciesList) {
      pickerItems.add(Text(
        currency,
        style: TextStyle(color: Colors.white), // White text
      ));
    }

    return CupertinoPicker(
      backgroundColor: Colors.lightBlue, // Light blue background
      itemExtent: 32.0,
      onSelectedItemChanged: (selectedIndex) {
        selectedCurrency = currenciesList[selectedIndex];
        getData();
      },
      children: pickerItems,
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> cards = [];
    for (String crypto in cryptoList) {
      String value = isWaiting ? '?' : (coinValues[crypto] ?? '?');
      cards.add(
        BitcoinCard(
          cryptoCurrency: crypto,
          selectedCurrency: selectedCurrency,
          value: value,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('🪙 Crypto Ticker'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Column(children: cards),
          Container(
            height: 150.0,
            alignment: Alignment.center,
            padding: EdgeInsets.only(bottom: 20.0),
            color: Colors.black,
            child: Platform.isIOS ? iOSPicker() : androidDropdown(),
          ),
        ],
      ),
    );
  }
}
