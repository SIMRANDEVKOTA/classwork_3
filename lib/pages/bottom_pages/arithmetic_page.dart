import 'package:classwork_3/models/arthemetic_model.dart';
import 'package:classwork_3/widgets/button_widget.dart';
import 'package:classwork_3/widgets/textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _globalKey = GlobalKey<FormState>();
  final TextEditingController firstContoller = TextEditingController();
  final TextEditingController secondContoller = TextEditingController();

  String? result;

  final _gap = const SizedBox(height: 8);

  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;

    final first = double.parse(firstContoller.text.trim());
    final second = double.parse(secondContoller.text.trim());
    final ArithmeticModel arithmeticModel = ArithmeticModel(
      first: first,
      second: second,
    );
    final answer = arithmeticModel.calculate(operator);
    setState(() {
      if (answer == null) {
        result = operator == '/' ? 'Cannot divide by zero' : 'Unknown operator';
      } else {
        result = '$answer';
      }
    });
  }

  @override
  void dispose() {
    firstContoller.dispose();
    secondContoller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _globalKey,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              MyTextFormField(
                controller: firstContoller,
                labelText: 'Enter first no',
                errorText: 'Please enter first no',
                isObscure: false,
                isNumber: true,
              ),
              _gap,
              MyTextFormField(
                controller: secondContoller,
                labelText: 'Enter second no',
                errorText: 'Please enter second no',
                isObscure: false,
                isNumber: true,
              ),
              _gap,

              MyButtonWidget(
                text: "Add",
                onPressed: () => calculate('+'),
              ),
              _gap,

              MyButtonWidget(
                text: "Subtract",
                onPressed: () => calculate('-'),
              ),
              _gap,

              MyButtonWidget(
                text: "Multiply",
                onPressed: () => calculate('*'),
              ),
              _gap,

              MyButtonWidget(
                text: "Divide",
                onPressed: () => calculate('/'),
              ),
              _gap,
              Text(
                result ?? '',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}