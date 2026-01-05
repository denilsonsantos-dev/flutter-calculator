import 'package:flutter/material.dart';

class CalculatorKeyboard extends StatelessWidget {
  final Function(String) onNumberPressed;
  final Function(String) onOperatorPressed;
  final VoidCallback onEqualsPressed;
  final VoidCallback onDecimalPressed;
  final VoidCallback onDeletePressed;
  final VoidCallback onClearPressed;
  final bool isDarkMode;

  const CalculatorKeyboard({
    super.key,
    required this.onNumberPressed,
    required this.onOperatorPressed,
    required this.onEqualsPressed,
    required this.onDecimalPressed,
    required this.onDeletePressed,
    required this.onClearPressed,
    required this.isDarkMode,
  });

  Color get _backgroundColor => isDarkMode ? Colors.grey[900]! : Colors.grey[200]!;
  Color get _buttonNumericBackground => isDarkMode ? Colors.grey[700]! : Colors.grey[300]!;
  Color get _buttonOperatorBackground => isDarkMode ? Colors.blueGrey[600]! : Colors.blueGrey;
  Color get _textColor => isDarkMode ? Colors.white : Colors.black87;

  Widget _buildButton(String text, Color backgroundColor, Color foregroundColor, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        padding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(text, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: _backgroundColor,
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildButton('C', Colors.orange[700]!, Colors.white, onClearPressed),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('⌫', Colors.blueGrey[500]!, Colors.white, onDeletePressed),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('÷', _buttonOperatorBackground, Colors.white, () => onOperatorPressed('/')),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildButton('7', _buttonNumericBackground, _textColor, () => onNumberPressed('7')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('8', _buttonNumericBackground, _textColor, () => onNumberPressed('8')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('9', _buttonNumericBackground, _textColor, () => onNumberPressed('9')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('×', _buttonOperatorBackground, Colors.white, () => onOperatorPressed('*')),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildButton('4', _buttonNumericBackground, _textColor, () => onNumberPressed('4')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('5', _buttonNumericBackground, _textColor, () => onNumberPressed('5')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('6', _buttonNumericBackground, _textColor, () => onNumberPressed('6')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('−', _buttonOperatorBackground, Colors.white, () => onOperatorPressed('-')),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildButton('1', _buttonNumericBackground, _textColor, () => onNumberPressed('1')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('2', _buttonNumericBackground, _textColor, () => onNumberPressed('2')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('3', _buttonNumericBackground, _textColor, () => onNumberPressed('3')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('+', _buttonOperatorBackground, Colors.white, () => onOperatorPressed('+')),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 2,
                  child: _buildButton('0', _buttonNumericBackground, _textColor, () => onNumberPressed('0')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('.', _buttonNumericBackground, _textColor, onDecimalPressed),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildButton('=', Colors.green[700]!, Colors.white, onEqualsPressed),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

