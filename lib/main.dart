import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/app_theme.dart';
import 'services/api_client.dart';
import 'services/local_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await LocalStorageService.init();
    runApp(const ProviderScope(child: MyApp()));
  } catch (e, stack) {
    runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: const Color(0xFF14171A),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Text(
                'Init error: $e\n\n$stack',
                style: const TextStyle(color: Colors.amber),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ApiClient _apiClient = ApiClient(baseUrl: 'http://localhost:8000');
  String _healthStatus = 'Offline';

  Future<void> _testHealth() async {
    setState(() => _healthStatus = 'Checking...');
    final ok = await _apiClient.checkHealth();
    setState(() {
      _healthStatus = ok ? 'Online' : 'Offline';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Client',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.industrialTheme,
      home: Scaffold(
        appBar: AppBar(title: const Text('System Status')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Local Storage: ${LocalStorageService.appBox.isOpen ? 'Ready' : 'Closed'}',
              ),
              const SizedBox(height: 12),
              Text('API: $_healthStatus'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _testHealth,
                child: const Text('Check API'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
