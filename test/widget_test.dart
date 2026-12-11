import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_app/main.dart';

void main() {
  testWidgets('recipe app renders navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeApp());

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
  });

  testWidgets('search navigation opens search screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RecipeApp());

    await tester.tap(find.text('Search'));
    await tester.pump();

    expect(find.text('Search Meals'), findsOneWidget);
  });
}
