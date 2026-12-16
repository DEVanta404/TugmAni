import 'package:flutter/material.dart';

void main() {
  runApp(const TugmAniApp());
}

class TugmAniApp extends StatelessWidget {
  const TugmAniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TugmAni',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2D6A4F)),
        useMaterial3: true,
      ),
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool loggedIn = false;

  @override
  Widget build(BuildContext context) {
    return loggedIn ? const MainShell() : Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('TugmAni', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Philippine agricultural supply chain'),
              const SizedBox(height: 32),
              TextField(decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
              const SizedBox(height: 16),
              TextField(obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
              const SizedBox(height: 16),
              FilledButton(onPressed: () => setState(() => loggedIn = true), child: const Padding(padding: EdgeInsets.all(12), child: Text('Log in'))),
              TextButton(onPressed: () {}, child: const Text('Forgot password')),
            ],
          ),
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  static const pages = [
    ('Home', Icons.home),
    ('Harvests', Icons.grass),
    ('Availability', Icons.inventory_2),
    ('Notifications', Icons.notifications),
    ('Profile', Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pages[index].$1)),
      body: Column(
        children: [
          const LinearProgressIndicator(value: 1),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(pages[index].$2, size: 48),
                  const SizedBox(height: 16),
                  Text('${pages[index].$1} placeholder'),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.grass), label: 'Harvests'),
          NavigationDestination(icon: Icon(Icons.inventory_2), label: 'Availability'),
          NavigationDestination(icon: Icon(Icons.notifications), label: 'Notifications'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
