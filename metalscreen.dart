import 'package:flutter/material.dart';

class Metalscreen extends StatelessWidget {
  final Map<String, dynamic> metal;
  const Metalscreen(this.metal, {super.key});

  @override
  Widget build(BuildContext context) {
    // Helper to display a row with a label and value
    Widget priceRow(String label, dynamic value) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.white70)),
            Text(
              value != null ? value.toString() : '-',
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const Icon(Icons.monetization_on, color: Color.fromARGB(255, 5, 215, 12)),
        centerTitle: true,
        title: Text(
          metal['name'] ?? 'Unknown Metal',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 5, 215, 12),
          ),
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 24, 24, 24),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                metal['image'],
                width: 120,
                height: 120,
              ),
              const SizedBox(height: 24),
              Text(
                metal['name'] ?? '',
                style: TextStyle(
                  color: metal['color'],
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              priceRow('Symbol', metal['symbol']),
              priceRow('Exchange', metal['exchange']),
              priceRow('Current Price', metal['price'] != null ? '\$${metal['price'].toStringAsFixed(2)}' : null),
              priceRow('Change', metal['ch']),
              priceRow('Change (%)', metal['chp']),
              priceRow('Previous Close', metal['prev_close_price']),
              priceRow('Open Price', metal['open_price']),
              priceRow('Low Price', metal['low_price']),
              priceRow('High Price', metal['high_price']),
              priceRow('Ask', metal['ask']),
              priceRow('Bid', metal['bid']),
              const Divider(color: Colors.white54, height: 32),
              priceRow('24k/gram', metal['price_gram_24k']),
              priceRow('22k/gram', metal['price_gram_22k']),
              priceRow('21k/gram', metal['price_gram_21k']),
              priceRow('20k/gram', metal['price_gram_20k']),
              priceRow('18k/gram', metal['price_gram_18k']),
              priceRow('16k/gram', metal['price_gram_16k']),
              priceRow('14k/gram', metal['price_gram_14k']),
              priceRow('10k/gram', metal['price_gram_10k']),
            ],
          ),
        ),
      ),
    );
  }
}