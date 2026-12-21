
import 'package:classwork_3/models/arthemetic_model.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _formKey = GlobalKey<FormState>();
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();
  double _result = 0;

  String? _validateNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a number';
    }

    final number = double.tryParse(value.trim());
    if (number == null || !number.isFinite) {
      return 'Please enter a valid number';
    }
    if (number < 0) {
      return 'Value cannot be negative';
    }
    return null;
  }

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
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
                controller: _principalController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Enter Principal',
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pink, width: 2),
                  ),
                ),
                validator: _validateNumber,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _rateController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Enter Rate (%)',
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pink, width: 2),
                  ),
                ),
                validator: _validateNumber,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _timeController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Enter Time (years)',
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
                      final principal = double.parse(
                        _principalController.text.trim(),
                      );
                      final rate = double.parse(_rateController.text.trim());
                      final time = double.parse(_timeController.text.trim());
                      setState(() {
                        _result = ArithmeticModel.simpleInterest(
                          principal,
                          rate,
                          time,
                        );
                      });
                    }
                  },
                  child: const Text('Calculate Interest'),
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
