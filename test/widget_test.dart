import 'package:app_screens/main.dart';
import 'package:app_screens/services/local_storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    Hive.init('test/hive');
    await Hive.openBox(LocalStorageService.appBoxName);
  });

  tearDownAll(() async {
    await Hive.close();
  });

  testWidgets('Core services screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Core Services Check'), findsOneWidget);
    expect(find.text('Hive Box Open: true'), findsOneWidget);
    expect(find.text('API Status: Not checked yet'), findsOneWidget);
    expect(find.text('Check /api/v1/health'), findsOneWidget);
  });
}
