import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:Qanoq/language.dart';
import 'package:Qanoq/main.dart';
import 'package:Qanoq/variables.dart';

void main() {
  testWidgets('changing language refreshes labels without clearing input', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
    await preferences.setString('Language', 'English');
    kalEngObj = {'entries': []};
    await changeLanguage('English');

    await tester.pumpWidget(const MaterialApp(home: app()));
    await tester.pumpAndSettle();

    expect(find.text('Word Lookup'), findsOneWidget);

    final analyzerInput = find.byType(TextField).first;
    await tester.enterText(analyzerInput, 'saved word');
    await tester.tap(find.byType(Tab).at(3));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Español').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Tab).first);
    await tester.pumpAndSettle();

    expect(find.text('Búsqueda de Palabras'), findsOneWidget);
    expect(
      tester.widget<TextField>(analyzerInput).controller!.text,
      'saved word',
    );
  });
}
