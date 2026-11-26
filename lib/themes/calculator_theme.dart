import '../constants/app_sizes.dart';
import '../constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import '../../domain/use_cases/base/operators_model.dart';
import '../../domain/use_cases/states/operators_states.dart';


abstract class CalculatorTheme {
  static Color getButtonColor(Operators operator) {
    switch (operator.runtimeType) {
      case Clear: return const Color(0xFFD32F2F);
      case Equal: return const Color(0xFF388E3C);
      case Operator: return const Color(0xFF0D47A1);
      case Number: return Colors.amber;
      default: return Colors.grey;
    }
  }

  static const displayStyle = TextStyle(
    fontSize: AppConstants.displayFontSize,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const buttonStyle = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: AppConstants.buttonFontSize,
    color: AppColors.textColor,
  );
}