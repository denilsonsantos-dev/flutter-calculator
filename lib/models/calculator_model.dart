/// Pure Model: Contains only business logic for calculations
/// No Flutter dependencies, easily testable
class CalculatorModel {
  final String displayExpression;
  final String currentInput;
  final String previousInput;
  final String? errorMessage;
  final bool isDarkMode;

  const CalculatorModel({
    this.displayExpression = '',
    this.currentInput = '0',
    this.previousInput = '',
    this.errorMessage,
    this.isDarkMode = false,
  });

  /// Formats a double result to a clean string representation
  String _formatResult(double value) {
    if (value == value.truncate()) {
      return value.truncate().toString();
    }
    return value
        .toStringAsFixed(6)
        .replaceAll(RegExp(r'0*$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  /// Performs calculation with the given operator
  CalculatorModel calculate(String operator) {
    if (previousInput.isEmpty || currentInput.isEmpty || errorMessage != null) {
      return this;
    }

    final prev = double.tryParse(previousInput);
    final current = double.tryParse(currentInput);

    if (prev == null || current == null) {
      return CalculatorModel(
        displayExpression: displayExpression,
        currentInput: currentInput,
        previousInput: previousInput,
        errorMessage: 'Invalid input',
      );
    }

    double? result;
    switch (operator) {
      case '+':
        result = prev + current;
        break;
      case '-':
        result = prev - current;
        break;
      case '*':
        result = prev * current;
        break;
      case '/':
        if (current == 0) {
          return CalculatorModel(
            displayExpression: displayExpression,
            currentInput: 'Erro',
            previousInput: previousInput,
            errorMessage: 'Division by zero',
          );
        }
        result = prev / current;
        break;
    }

    return CalculatorModel(
      displayExpression: '$displayExpression =',
      currentInput: _formatResult(result!),
      previousInput: '',
      errorMessage: null,
    );
  }

  /// Updates display expression when an operator is pressed
  CalculatorModel setOperator(String operator) {
    if (currentInput.isEmpty || currentInput == 'Erro') {
      return this;
    }

    return CalculatorModel(
      displayExpression: '$currentInput ${_operatorSymbol(operator)}',
      currentInput: '',
      previousInput: currentInput,
      errorMessage: null,
    );
  }

  /// Converts internal operator to display symbol
  String _operatorSymbol(String op) {
    switch (op) {
      case '+':
        return '+';
      case '-':
        return '−';
      case '*':
        return '×';
      case '/':
        return '÷';
      default:
        return op;
    }
  }

  /// Appends a number to the current input
  CalculatorModel appendNumber(String number) {
    if (errorMessage != null) {
      return CalculatorModel(currentInput: number);
    }

    if (currentInput == '0' || currentInput == 'Erro') {
      return CalculatorModel(currentInput: number);
    }

    return CalculatorModel(
      displayExpression: displayExpression,
      currentInput: currentInput + number,
      previousInput: previousInput,
      errorMessage: null,
    );
  }

  /// Adds a decimal point if not already present
  CalculatorModel addDecimal() {
    if (errorMessage != null || currentInput.contains('.')) {
      return this;
    }

    return CalculatorModel(
      displayExpression: displayExpression,
      currentInput: '$currentInput.',
      previousInput: previousInput,
      errorMessage: null,
    );
  }

  /// Deletes the last character
  CalculatorModel deleteLast() {
    if (errorMessage != null) {
      return const CalculatorModel();
    }

    if (currentInput.length <= 1) {
      return const CalculatorModel(currentInput: '0');
    }

    return CalculatorModel(
      displayExpression: displayExpression,
      currentInput: currentInput.substring(0, currentInput.length - 1),
      previousInput: previousInput,
      errorMessage: null,
    );
  }

  /// Clears all state
  CalculatorModel clear() {
    return const CalculatorModel();
  }
}

