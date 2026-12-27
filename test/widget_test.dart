import 'package:flutter_test/flutter_test.dart';

import 'package:clase_07/main.dart';
import 'package:clase_07/ui/pages/pages.dart';

void main() {
  testWidgets('La app arranca mostrando el catálogo', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(CatalogoPage), findsOneWidget);
  });
}
