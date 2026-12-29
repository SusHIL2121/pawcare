import 'package:material_ui/material_ui.dart';

class CategoryBox extends StatelessWidget {
  const new({
    super.key,
    required this.name,
    //  required this.icon
  });

  final String name;
  // final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 80,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFDDF3EF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // // Icon(icon, size: 25, color: const Color(0xFF176B67)),
            // const SizedBox(height: 5),
            Text(
              name,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
