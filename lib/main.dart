import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}

class Transport {
  String name;
  String timing;
  double fare;

  Transport({required this.name, required this.timing, required this.fare});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Local Transport Scheduler",
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/details': (context) => DetailsScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Transport> transportList = [
    Transport(name: "City Bus - Route 101", timing: "08:00 AM - 09:00 AM", fare: 20),
    Transport(name: "Metro Line 2", timing: "09:30 AM - 10:00 AM", fare: 35),
    Transport(name: "Taxi Service", timing: "Available 24/7", fare: 150),
    Transport(name: "Shared Auto Route 5", timing: "Every 15 minutes", fare: 10),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Local Transport Scheduler", style: TextStyle(letterSpacing: 2)),
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: transportList.length,
        itemBuilder: (context, index) {
          final transport = transportList[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.directions_bus, color: Colors.blue, size: 40),
              title: Text(transport.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Text("Timing: ${transport.timing}\nFare: ₹${transport.fare}"),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/details',
                    arguments: transport,
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text("Check Schedule"),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Transport transport = ModalRoute.of(context)!.settings.arguments as Transport;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Transport Details"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Card(
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transport.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text("Timing: ${transport.timing}", style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                Text("Fare: ₹${transport.fare}", style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 20),
                const Text("Have a safe journey!", style: TextStyle(fontSize: 18, color: Colors.green)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
