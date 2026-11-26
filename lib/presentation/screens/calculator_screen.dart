import 'package:flutter/services.dart';
import '../cubit/calculator_cubit.dart';
import '../states/calculator_states.dart';
import '../layouts/calculator_layout.dart';
import '../../themes/calculator_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/use_cases/base/operators_model.dart';


class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  void _statesListener(BuildContext context, CalculatorStates state) {
    if (state is ErrorState) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.message),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  void _onOperatorPressed(Operators operators, BuildContext context) {
    final cubit = CalculatorCubit.get(context);
    cubit.getButtonResult(operators);
  }

  Widget _calculatorButton({
    required Operators operators,
    required BuildContext context,
    required Color backgroundColor
  }) {
    return MaterialButton(
      onPressed: () => _onOperatorPressed(operators, context),
      color: backgroundColor,
      shape: const CircleBorder(),
      padding: const EdgeInsets.all(20.0),
      child: Text(
        operators.value,
        style: CalculatorTheme.buttonStyle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return BlocConsumer<CalculatorCubit, CalculatorStates>(
        listener: (context, state) => _statesListener(context, state),
        builder: (context, state) =>
            Scaffold(
              body: CalculatorLayout(
                calculatorModel: state.calculatorModel,
                buttonBuilder: (context, operator) =>
                    _calculatorButton(
                      context: context,
                      operators: operator,
                      backgroundColor: CalculatorTheme.getButtonColor(operator),
                    ),
              ),
            )
    );
  }
}