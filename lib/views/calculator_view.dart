import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/calculator_viewmodel.dart';
import 'components/display.dart';
import 'components/keyboard.dart';
import 'components/theme_switcher.dart';

/// Main View: Composes all components and consumes ViewModel state
class CalculatorView extends StatelessWidget {
  const CalculatorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calculator',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Consumer<CalculatorViewModel>(
            builder: (context, viewModel, child) {
              return ThemeSwitcher(
                isDarkMode: viewModel.isDarkMode,
                onToggle: viewModel.toggleTheme,
              );
            },
          ),
        ],
      ),
      body: Consumer<CalculatorViewModel>(
        builder: (context, viewModel, child) {
          final state = viewModel.state;
          return Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              CalculatorDisplay(
                currentInput: state.currentInput,
                displayExpression: state.displayExpression,
                errorMessage: state.errorMessage,
                isDarkMode: state.isDarkMode,
              ),
              Expanded(
                child: CalculatorKeyboard(
                  isDarkMode: state.isDarkMode,
                  onNumberPressed: viewModel.appendNumber,
                  onOperatorPressed: viewModel.setOperator,
                  onEqualsPressed: viewModel.calculate,
                  onDecimalPressed: viewModel.addDecimal,
                  onDeletePressed: viewModel.deleteLast,
                  onClearPressed: viewModel.clear,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

