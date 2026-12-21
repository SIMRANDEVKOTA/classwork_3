
import 'package:classwork_3/pages/bottom_pages/area_of_circle_page.dart';
import 'package:classwork_3/pages/bottom_pages/arithmetic_page.dart';
import 'package:classwork_3/pages/bottom_pages/simple_interest_page.dart';
import 'package:classwork_3/pages/bottom_pages/student_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<String> _titles = const [
    "Arithmetic Operation",
    "Area of Circle",
    "Simple Interest",
    "Student Details",
  ];

  List<Widget> lstBottomScreen = [
    const ArithmeticPage(),
    const AreaOfCirclePage(),
    const SimpleInterestPage(),
    const StudentDetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: lstBottomScreen,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.area_chart_rounded),
            label: 'Circle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.money),
            label: 'Interest',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            label: 'Students',
          ),
        ],
        backgroundColor: Colors.pink,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
