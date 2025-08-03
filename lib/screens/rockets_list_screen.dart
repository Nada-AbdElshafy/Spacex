import 'package:flutter/material.dart';
import '../models/rocket_data.dart';
import '../services/get_rockets.dart';
import 'rocket_details_screen.dart';

class RocketsListScreen extends StatefulWidget {
  const RocketsListScreen({super.key});

  @override
  State<RocketsListScreen> createState() => _RocketsListScreenState();
}

class _RocketsListScreenState extends State<RocketsListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Rockets List'),
        backgroundColor: Colors.deepPurple[900],
        centerTitle: true,
      ),
      body: FutureBuilder<List<Rocket>>(
        future: RocketService.fetchRockets(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.white));
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No rockets found.', style: TextStyle(color: Colors.white)));
          } else {
            final rockets = snapshot.data!;
            return RefreshIndicator(
              color: Colors.deepPurple,
              backgroundColor: Colors.black,
              onRefresh: () async {
                setState(() {}); // يعمل تحديث للـ FutureBuilder
              },
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: rockets.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  final rocket = rockets[index];
                  return Card(
                    color: Colors.grey[900],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4,
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            child: Image.network(
                              rocket.image,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.network(
                                  'https://upload.wikimedia.org/wikipedia/commons/thumb/d/de/SpaceX-Logo.svg/512px-SpaceX-Logo.svg.png',
                                  fit: BoxFit.contain,
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Text(
                                rocket.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => RocketDetailsScreen(rocketId: rocket.id),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepPurple,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                                child: const Text('Rocket Details'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
