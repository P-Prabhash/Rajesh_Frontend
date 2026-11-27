import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:rajesh_gold_pawn_frontend/app.dart';
import 'package:rajesh_gold_pawn_frontend/features/authentication/providers/auth_provider.dart';

void main() {
  testWidgets('Rajesh Gold & Pawn Login Screen widget test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
        ],
        child: const RajeshGoldPawnApp(),
      ),
    );

    expect(find.text('LOGIN'), findsWidgets);
  });
}
