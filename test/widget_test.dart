import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:calculator/viewmodels/calculator_viewmodel.dart';
import 'package:calculator/views/calculator_view.dart';

void main() {
  testWidgets('Calculator app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => CalculatorViewModel()),
        ],
        child: const MaterialApp(home: CalculatorView()),
      ),
    );

    expect(find.text('Calculator'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('Calculator button presses', (WidgetTester tester) async {
    final viewModel = CalculatorViewModel();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: viewModel),
        ],
        child: const MaterialApp(home: CalculatorView()),
      ),
    );

    await tester.tap(find.text('1'));
    await tester.tap(find.text('2'));
    await tester.pump();

    expect(find.text('12'), findsOneWidget);
  });
}

