
import 'package:classwork_3/models/student_model.dart';
import 'package:classwork_3/widgets/alert_dialog.dart';
import 'package:material_ui/material_ui.dart';

class OutputPage extends StatefulWidget {
  const OutputPage({super.key});

  @override
  State<OutputPage> createState() => _OutputPageState();
}

class _OutputPageState extends State<OutputPage> {
  List<Student> lstStudents = [];

  @override
  void didChangeDependencies() {
    lstStudents = ModalRoute.of(context)!.settings.arguments as List<Student>;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Output Page'),
        backgroundColor: Colors.pink.shade100,
      ),
      body: lstStudents.isEmpty
          ? const Center(
              child: Text('output page', style: TextStyle(fontSize: 24)),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: StudentListView(
                lstStudents: lstStudents,
                isCard: true,
                onDeleted: () => setState(() {}),
              ),
            ),
    );
  }
}
