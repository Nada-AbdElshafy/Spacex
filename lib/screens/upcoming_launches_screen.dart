import 'package:flutter/material.dart';
import '../models/launch_data.dart';
import '../services/get_launches.dart';
import '../widgets/launch_card.dart';

class UpcomingLaunchesScreen extends StatefulWidget {
  const UpcomingLaunchesScreen({super.key});

  @override
  State<UpcomingLaunchesScreen> createState() =>
      _UpcomingLaunchesScreenState();
}

class _UpcomingLaunchesScreenState extends State<UpcomingLaunchesScreen> {
  List<Launch> launches = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadLaunches();
  }

  Future<void> loadLaunches() async {
    setState(() => loading = true);
    try {
      final fetched = await LaunchService.fetchUpcomingLaunches();
      setState(() {
        launches = fetched;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[900],
        centerTitle: true,
        title: const Text('Upcoming Launches'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : RefreshIndicator(
        color: Colors.deepPurple,
        backgroundColor: Colors.black,
        onRefresh: loadLaunches,
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: launches.length,
          itemBuilder: (context, index) {
            return LaunchCard(launch: launches[index]);
          },
        ),
      ),
    );
  }
}
