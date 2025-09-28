import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

void main() async {
  stdout.write("Enter cryptocurrency symbol (e.g., bitcoin, ethereum): ");
  String? symbol = stdin.readLineSync();
  if (symbol == null || symbol.isEmpty) {
    print("Invalid input.");
    return;
  }

  await fetchCryptoPrice(symbol.toLowerCase());
}

Future<void> fetchCryptoPrice(String symbol) async {
  final url = Uri.parse(
    'https://api.coingecko.com/api/v3/simple/price?ids=$symbol&vs_currencies=usd',
  );

  try {
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data.containsKey(symbol)) {
        final price = data[symbol]['usd'];
        print("Current price of $symbol: \$$price USD");
      } else {
        print("Cryptocurrency '$symbol' not found.");
      }
    } else {
      print("Failed to fetch data. Status code: ${response.statusCode}");
    }
  } catch (e) {
    print("Error fetching crypto price: $e");
  }
}
