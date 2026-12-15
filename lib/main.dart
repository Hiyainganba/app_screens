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
  // Use http://localhost:8000 in Chrome; change to http://10.0.2.2:8000 for Android emulator
  final ApiClient _apiClient = ApiClient(baseUrl: 'http://localhost:8000');
  String _healthStatus = 'Not checked yet';

  Future<void> _testHealth() async {
    setState(() => _healthStatus = 'Checking...');
    final ok = await _apiClient.checkHealth();
    setState(() {
      _healthStatus = ok ? 'Backend online (200)' : 'Backend unreachable';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 1 Starter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.industrialTheme,
      home: Scaffold(
        appBar: AppBar(title: const Text('Core Services Check')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Hive Box Open: ${LocalStorageService.appBox.isOpen}'),
              const SizedBox(height: 12),
              Text('API Status: $_healthStatus'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _testHealth,
                child: const Text('Check /api/v1/health'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}