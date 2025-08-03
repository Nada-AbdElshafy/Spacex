import 'package:flutter/material.dart';
import '../models/rocket_data.dart';
import '../services/get_rockets.dart';

class RocketDetailsScreen extends StatefulWidget {
  final String rocketId;

  const RocketDetailsScreen({super.key, required this.rocketId});

  @override
  State<RocketDetailsScreen> createState() => _RocketDetailsScreenState();
}

class _RocketDetailsScreenState extends State<RocketDetailsScreen> {
  Rocket? rocket;
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    loadRocket();
  }

  Future<void> loadRocket() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await RocketService.fetchRocketById(widget.rocketId);
      setState(() {
        rocket = result;
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[900],
        centerTitle: true,
        title: const Text('Rocket Details'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : error != null
          ? Center(child: Text('Error: $error', style: const TextStyle(color: Colors.red)))
          : RefreshIndicator(
        color: Colors.deepPurple,
        backgroundColor: Colors.black,
        onRefresh: loadRocket,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  rocket!.image,
                  width: MediaQuery.of(context).size.width * 0.9,
                  height: 220,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.network(
                      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/de/SpaceX-Logo.svg/512px-SpaceX-Logo.svg.png',
                      height: 220,
                      fit: BoxFit.contain,
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Table(
                  columnWidths: const {
                    0: IntrinsicColumnWidth(),
                    1: FixedColumnWidth(150),
                  },
                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                  children: [
                    _buildRow('Name:', rocket!.name),
                    _buildRow('Height (m):', rocket!.height.toString()),
                    _buildRow('Mass (kg):', rocket!.mass.toString()),
                    _buildRow('First Flight:', rocket!.firstFlight),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  TableRow _buildRow(String label, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            textAlign: TextAlign.right,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
            textAlign: TextAlign.left,
          ),
        ),
      ],
    );
  }
}
