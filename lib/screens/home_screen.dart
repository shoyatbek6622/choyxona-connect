import 'package:flutter/material.dart';

import '../data/tea_houses.dart';
import '../models/tea_house.dart';
import '../widgets/category_chip.dart';
import '../widgets/search_box.dart';
import '../widgets/tea_house_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String search = "";

  List<TeaHouse> get filteredTeaHouses {
    if (search.isEmpty) {
      return teaHouses;
    }

    return teaHouses.where((teaHouse) {
      return teaHouse.name.toLowerCase().contains(
            search.toLowerCase(),
          );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Choyxona Connect"),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Assalomu alaykum 👋",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Bugun qaysi choyxonaga boramiz?",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SearchBox(
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
            ),

            const SizedBox(height: 20),

            const SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [

                  CategoryChip(
                    title: "Milliy",
                    icon: Icons.restaurant,
                  ),

                  SizedBox(width: 10),

                  CategoryChip(
                    title: "Oilaviy",
                    icon: Icons.family_restroom,
                  ),

                  SizedBox(width: 10),

                  CategoryChip(
                    title: "Palov",
                    icon: Icons.rice_bowl,
                  ),

                  SizedBox(width: 10),

                  CategoryChip(
                    title: "Kabob",
                    icon: Icons.local_fire_department,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Mashhur choyxonalar",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),
                        ...filteredTeaHouses.map(
              (teaHouse) => TeaHouseCard(
                teaHouse: teaHouse,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(
                        teaHouse: teaHouse,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}