
import 'package:classwork_3/models/student_model.dart';
import 'package:material_ui/material_ui.dart';

class AlertDialogWidget extends StatelessWidget {
  const AlertDialogWidget({
    super.key,
    required this.student,
    required this.onYes,
  });

  final Student student;
  final VoidCallback onYes;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Delete ?"),
      content: Text("Are you sure you want to delete ${student.fname} ??"),
      actions: [
        TextButton(
          child: const Text("No"),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Colors.pink,
          ),
          child: const Text("Yes"),
          onPressed: () {
            onYes();
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}

class StudentListView extends StatefulWidget {
  const StudentListView({
    super.key,
    required this.lstStudents,
    required this.onDeleted,
    this.isCard = false,
  });

  final List<Student> lstStudents;

  final VoidCallback onDeleted;
  final bool isCard;

  @override
  State<StudentListView> createState() => _StudentListViewState();
}

class _StudentListViewState extends State<StudentListView> {
  void _showAlertDialog(BuildContext context, Student student) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialogWidget(
          student: student,
          onYes: () {
            setState(() {
              widget.lstStudents.remove(student);
            });
            widget.onDeleted();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) =>
          widget.isCard ? const SizedBox() : const Divider(),
      itemCount: widget.lstStudents.length,
      itemBuilder: (context, index) {
        final student = widget.lstStudents[index];
        final tile = ListTile(
          leading: widget.isCard
              ? CircleAvatar(
                  backgroundColor: Colors.pink.shade100,
                  child: Text('${index + 1}'),
                )
              : const Icon(Icons.abc_outlined),
          title: Text('${student.fname} ${student.lname}'),
          subtitle: Text(student.city),
          trailing: IconButton(
            onPressed: () {
              _showAlertDialog(context, student);
            },
            icon: const Icon(Icons.delete, color: Colors.pink),
          ),
        );
        if (!widget.isCard) return tile;
        return Card(
          color: Colors.pink.shade50,
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: tile,
        );
      },
    );
  }
}
