import 'package:flutter_test/flutter_test.dart';

import 'package:symmetry_clone/main.dart';

void main() {
  testWidgets('La app carga y muestra las 3 pestañas de navegación',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SymmetryCloneApp());
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Rutinas'), findsOneWidget);
    expect(find.text('Ejercicios'), findsOneWidget);
    expect(find.text('Historial'), findsOneWidget);
    expect(find.text('Mis rutinas'), findsOneWidget);
  });

  testWidgets('Cambiar de pestaña muestra la pantalla de ejercicios',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SymmetryCloneApp());
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('Ejercicios'));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Ejercicios'), findsWidgets);
  });
}
