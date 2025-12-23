import 'package:flutter/material.dart';
import 'package:metal_price/networ/dio_helper.dart';
import 'package:dio/dio.dart';
import 'package:metal_price/metalscreen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Map<String, dynamic>> metalList = [
    {
      'name': 'Gold',
      'image': 'images/gold.png',
      'color': const Color.fromARGB(255, 202, 182, 4),
      'symbol': 'XAU/USD',
    },
    {
      'name': 'Silver',
      'image': 'images/silver.png',
      'color': Colors.grey,
      'symbol': 'XAG/USD',
    },
    {
      'name': 'Platinum',
      'image': 'images/platinum.jpg',
      'color': const Color.fromARGB(255, 229, 228, 226),
      'symbol': 'XPT/USD',
    },
    {
      'name': 'Palladium',
      'image': 'images/palladium.jpg',
      'color': const Color.fromARGB(255, 229, 228, 226),
      'symbol': 'XPD/USD',
    },

    // Add more metals here if needed
  ];

  @override
  void initState() {
    super.initState();
    getMetalPrices();
  }
// colect data from API
  Future<void> getMetalPrices() async {
    try {
      for (int i = 0; i < metalList.length; i++) {
        final symbol = metalList[i]['symbol'];
        Response response = await DioHelper.getData(symbol);
        setState(() {
          metalList[i].addAll(response.data); // Merge all API fields dynamically
        });
      }
    } catch (e) {
      print('Error fetching metal prices: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(31, 57, 56, 56),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const Icon(Icons.monetization_on, color: Color.fromARGB(255, 5, 215, 12)),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              'Metal ',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Price',
              style: TextStyle(
                color: Color.fromARGB(255, 194, 191, 7),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 6, 6, 6),
          borderRadius: BorderRadius.circular(16),
        ),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.8,
          children: metalList.map((metal) =>
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Metalscreen(metal),
                  ),
                );
              },
              child: MetalCard(metal: metal),
            )
          ).toList(),
        ),
      ),
    );
  }
}

class MetalCard extends StatelessWidget {
  final Map<String, dynamic> metal;
  const MetalCard({super.key, required this.metal});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            metal['image'],
            width: MediaQuery.of(context).size.width / 4,
            height: MediaQuery.of(context).size.height / 8,
          ),
          const SizedBox(height: 10),
          Text(
            metal['name'],
            style: TextStyle(
              color: metal['color'],
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width / 15,
              shadows: [
                Shadow(
                  color: Colors.yellow[100]!,
                  offset: const Offset(2, 2),
                  blurRadius: 5,
                ),
              ],
            ),
          ),
          Text(
            metal['price'] != null ? '\$${metal['price'].toStringAsFixed(2)}' : 'Loading...',
            style: TextStyle(
              color: Colors.white,
              fontSize: MediaQuery.of(context).size.width / 20,
            ),
          ),
        ],
      ),
    );
  }
}