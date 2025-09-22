import 'package:flutter/material.dart';
import 'dart:io';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sidebar Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Home Page'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.login_rounded),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeDetailPage()),
                );
              },
            ),
            const ListTile(
              leading: Icon(Icons.info),
              title: Text('About'),
            ),
            const ListTile(
              leading: Icon(Icons.contact_mail),
              title: Text('Contact'),
            ),
            const ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Quit'),
              onTap: () {
                exit(0); // Forcefully quits the app
              },
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(''), // Empty
      ),
    );
  }
}

class HomeDetailPage extends StatefulWidget {
  const HomeDetailPage({super.key});

  @override
  State<HomeDetailPage> createState() => _HomeDetailPageState();
}

class _HomeDetailPageState extends State<HomeDetailPage> {
  bool showFields = false;
  String dropdown1 = 'Option 1';
  String dropdown2 = 'Option 1';
  String dropdown3 = 'Option 1';
  final numberController = TextEditingController();

  final List<String> options = ['Option 1', 'Option 2', 'Option 3'];
  final List<String> sentHistory = []; // Store sent values

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Page')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView( // scroll
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('Enable Options'),
                  Checkbox(
                    value: showFields,
                    onChanged: (value) {
                      setState(() {
                        showFields = value!;
                      });
                    },
                  ),
                ],
              ),
              if (showFields) ...[
                const SizedBox(height: 10),
                const Text('Dropdown 1'),
                DropdownButton<String>(
                  value: dropdown1,
                  items: options.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      dropdown1 = newValue!;
                    });
                  },
                ),
                const SizedBox(height: 10),
                const Text('Dropdown 2'),
                DropdownButton<String>(
                  value: dropdown2,
                  items: options.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      dropdown2 = newValue!;
                    });
                  },
                ),
                const SizedBox(height: 10),
                const Text('Dropdown 3'),
                DropdownButton<String>(
                  value: dropdown3,
                  items: options.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      dropdown3 = newValue!;
                    });
                  },
                ),
                const SizedBox(height: 10),
                const Text('Enter a number'),
                TextField(
                  controller: numberController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter number',
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        final number = numberController.text;
                        if (number.isNotEmpty) {
                          sentHistory.add(
                            'Sent: $number | $dropdown1, $dropdown2, $dropdown3',
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Sent: $number')),
                          );
                          numberController.clear(); // Clear input
                          setState(() {}); // Refresh to show history
                        }
                      },
                      child: const Text('Send'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Quit'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (sentHistory.isNotEmpty) ...[
                  const Text('Sent History:', style: TextStyle(fontWeight: FontWeight.bold)),
                  ...sentHistory.map((entry) => Text(entry)).toList(),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
