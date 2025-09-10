import 'dart:convert';
import 'package:http/http.dart' as http;

const List<String> currenciesList = [
  'usd', 'eur', 'inr', 'gbp', 'aud', 'cad', 'jpy', 'cny'
];

const List<String> cryptoList = [
  'bitcoin', 'ethereum', 'litecoin'
];

// --- CoinGecko Base URL ---
const String coinGeckoBaseURL =
    'https://api.coingecko.com/api/v3/simple/price';

class CoinData {

  Future<Map<String, String>> getCoinData(String selectedCurrency) async {
    Map<String, String> cryptoPrices = {};

    try {
      // Build the request URL for multiple coins at once
      final url =
          'https://api.coingecko.com/api/v3/simple/price?ids=bitcoin&vs_currencies=${null}';


      print('Requesting: $url');
      final response = await http.get(Uri.parse(url));

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        for (String crypto in cryptoList) {
          if (data[crypto] != null &&
              data[crypto][selectedCurrency] != null) {
            final price = data[crypto][selectedCurrency];
            cryptoPrices[crypto] = price.toString();
          } else {
            cryptoPrices[crypto] = "N/A"; // if API didn’t return
          }
        }
      } else {
        throw Exception(
            'Failed request: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print("Error fetching data: $e");
      throw Exception("Network or parsing error");
    }

    return cryptoPrices;
  }
}

// Example usage (for testing)
void main() async {
  CoinData coinData = CoinData();

  try {
    Map<String, String> prices = await coinData.getCoinData('usd');
    print('Crypto Prices in USD: $prices');
  } catch (e) {
    print('Error: $e');
  }
}