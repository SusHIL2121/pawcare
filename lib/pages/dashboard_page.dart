import 'package:material_ui/material_ui.dart';
import 'package:pawcare/pages/bottom/home_page.dart';
import 'package:pawcare/pages/bottom/profile_page.dart';
import 'package:pawcare/pages/bottom/shop_page.dart';
import 'package:pawcare/pages/bottom/vets_page.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  List<Widget> lstBottomScreen = [
    const HomePage(),
    const ShopPage(),
    const VetsPage(),
    const ProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'PawCare',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: lstBottomScreen[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.shop), label: 'Shop'),
            BottomNavigationBarItem(
              icon: Icon(Icons.local_hospital),
              label: 'Vets',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
          selectedItemColor: const Color(0xFF176B67),
          unselectedItemColor: Colors.black,
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
