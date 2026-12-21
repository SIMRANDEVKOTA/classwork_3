
import 'package:classwork_3/models/arthemetic_model.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final _formKey = GlobalKey<FormState>();
  final _radiusController = TextEditingController();
  double _result = 0;

  String? _validateNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a radius';
    }

    final number = double.tryParse(value.trim());
    if (number == null || !number.isFinite) {
      return 'Please enter a valid number';
    }
    if (number < 0) {
      return 'Radius cannot be negative';
    }
    return null;
  }

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: _radiusController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Enter Radius',
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pink, width: 2),
                  ),
                ),
                validator: _validateNumber,
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink.shade100,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final radius = double.parse(
                        _radiusController.text.trim(),
                      );
                      setState(() {
                        _result = ArithmeticModel.areaOfCircle(radius);
                      });
                    }
                  },
                  child: const Text('Calculate Area'),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Result: ${_result.toStringAsFixed(2)}',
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
