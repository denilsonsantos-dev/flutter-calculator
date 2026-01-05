import 'package:flutter/material.dart';

/// Display Component: Shows current input, expression, and errors
class CalculatorDisplay extends StatelessWidget {
  final String currentInput;
  final String displayExpression;
  final String? errorMessage;
  final bool isDarkMode;

  const CalculatorDisplay({
    super.key,
    required this.currentInput,
    required this.displayExpression,
    required this.errorMessage,
    required this.isDarkMode,
  });

  Color get _backgroundColor => isDarkMode ? Colors.grey[900]! : Colors.grey[200]!;
  Color get _separatorColor => isDarkMode ? Colors.grey[900]! : Colors.grey[200]!;
  Color get _textColor => isDarkMode ? Colors.white : Colors.black87;
  Color get _expressionColor => isDarkMode ? Colors.grey[400]! : Colors.grey[700]!;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final displayHeight = screenHeight * 0.35;
    
    return SizedBox(
      height: displayHeight,
      child: Column(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.bottomRight,
              color: _backgroundColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (displayExpression.isNotEmpty)
                    Text(
                      displayExpression,
                      style: TextStyle(
                        fontSize: 20,
                        color: _expressionColor,
                      ),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    currentInput,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: errorMessage != null ? Colors.red : _textColor,
                    ),
                  ),
                  if (errorMessage != null)
                    Text(
                      errorMessage!,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                      ),
                    ),
                ],
              ),
            ),
          ),
          Container(
            height: 20,
            color: _separatorColor,
          ),
        ],
      ),
    );
  }
}

