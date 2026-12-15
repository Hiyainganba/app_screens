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

  testWidgets('System status screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('System Status'), findsOneWidget);
    expect(find.text('Local Storage: Ready'), findsOneWidget);
    expect(find.text('API: Offline'), findsOneWidget);
    expect(find.text('Check API'), findsOneWidget);
  });
}
