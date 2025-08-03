import 'package:flutter/material.dart';
import '../models/launch_data.dart';
import '../services/get_launches.dart';
import '../widgets/launch_card.dart';
import '../screens/upcoming_launches_screen.dart';
import '../screens/rockets_list_screen.dart';
import 'package:intl/intl.dart';

class GetLaunchesScreen extends StatefulWidget {
  const GetLaunchesScreen({super.key});

  @override
  State<GetLaunchesScreen> createState() => _GetLaunchesScreenState();
}

class _GetLaunchesScreenState extends State<GetLaunchesScreen> {
  List<Launch> allLaunches = [];
  List<Launch> filteredLaunches = [];
  bool loading = true;
  final TextEditingController searchController = TextEditingController();

  String formatDate(String dateUtc) {
    try {
      final date = DateTime.parse(dateUtc);
      return DateFormat.yMMMMd().format(date);
    } catch (e) {
      return 'Unknown Date';
    }
  }

  @override
  void initState() {
    super.initState();
    loadLaunches();
  }

  Future<void> loadLaunches() async {
    setState(() {
      loading = true;
    });

    try {
      final launches = await LaunchService.fetchPastLaunches();
      setState(() {
        allLaunches = launches;
        filteredLaunches = launches;
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
      });
    }
  }

  void filterSearch(String query) {
    final results = allLaunches
        .where((launch) =>
        launch.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    setState(() {
      filteredLaunches = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[900],
        centerTitle: true,
        title: const Text('Past Launches'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const UpcomingLaunchesScreen()),
              );
            },
            child:
            const Text('Upcoming', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RocketsListScreen()),
              );
            },
            child:
            const Text('Rockets', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search by mission name...',
                hintStyle: TextStyle(color: Colors.grey[400]),
                filled: true,
                fillColor: Colors.grey[850],
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: filterSearch,
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              color: Colors.deepPurple,
              backgroundColor: Colors.black,
              onRefresh: loadLaunches,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: filteredLaunches.length,
                itemBuilder: (context, index) {
                  return LaunchCard(launch: filteredLaunches[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
