import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:medicalenglish/core/data.dart';
import 'package:medicalenglish/core/logic.dart';
import 'package:medicalenglish/core/store.dart';
import 'package:medicalenglish/core/strings.dart';
import 'package:medicalenglish/main.dart';

void main() {
  testWidgets('learn, practice and progress flow', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = await Store.open();
    await tester.pumpWidget(MedicalEnglish(store: store));
    await tester.pumpAndSettle();
    expect(find.text('Checklist'), findsOneWidget);
    await tester.tap(find.text('Terms'));
    await tester.pumpAndSettle();
    expect(find.text('${craft.words.length} terms'), findsOneWidget);

    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Medical English quiz (choose)'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Question 1 of 10'), findsOneWidget);
    await tester.tap(find.byType(OutlinedButton).first);
    await tester.pumpAndSettle();
    expect(find.text('Next'), findsOneWidget);
    var seenAny = false;
    for (var i = 0; i < craft.quiz.length; i++) {
      if (seen(store, 'me', i, 3)) seenAny = true;
    }
    expect(seenAny, true);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Seen 1 of ${craft.quiz.length}'),
      findsOneWidget,
    );

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(localeNames['ar']!));
    await tester.pumpAndSettle();
    expect(find.text(S('ar').t('tab_settings')), findsWidgets);
  });
}
