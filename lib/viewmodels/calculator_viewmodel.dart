import 'package:flutter/foundation.dart';
import '../models/calculator_model.dart';

/// ViewModel: Manages state and exposes observables via ValueNotifier
/// Follows MVVM pattern - contains no UI code
class CalculatorViewModel with ChangeNotifier {
  final ValueNotifier<CalculatorModel> _state;
  String _currentOperator = '';

  CalculatorViewModel() : _state = ValueNotifier(const CalculatorModel());

  // Public getters for observable state
  CalculatorModel get state => _state.value;
  ValueNotifier<CalculatorModel> get stateNotifier => _state;

  // Computed properties for convenient access
  String get currentInput => _state.value.currentInput;
  String get displayExpression => _state.value.displayExpression;
  String? get errorMessage => _state.value.errorMessage;
  bool get isDarkMode => _state.value.isDarkMode;

  // Commands (public methods that modify state)
  void appendNumber(String number) {
    _state.value = _state.value.appendNumber(number);
    notifyListeners();
  }

  void setOperator(String operator) {
    _currentOperator = operator;
    _state.value = _state.value.setOperator(operator);
    notifyListeners();
  }

  void calculate() {
    if (_currentOperator.isNotEmpty) {
      _state.value = _state.value.calculate(_currentOperator);
      _currentOperator = '';
      notifyListeners();
    }
  }

  void addDecimal() {
    _state.value = _state.value.addDecimal();
    notifyListeners();
  }

  void deleteLast() {
    _state.value = _state.value.deleteLast();
    notifyListeners();
  }

  void clear() {
    _currentOperator = '';
    _state.value = const CalculatorModel();
    notifyListeners();
  }

  void toggleTheme() {
    _state.value = CalculatorModel(
      displayExpression: _state.value.displayExpression,
      currentInput: _state.value.currentInput,
      previousInput: _state.value.previousInput,
      errorMessage: _state.value.errorMessage,
      isDarkMode: !_state.value.isDarkMode,
    );
    notifyListeners();
  }
}

