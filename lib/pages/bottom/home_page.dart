import 'package:material_ui/material_ui.dart';
import 'package:pawcare/widgets/category_box.dart';
import 'package:pawcare/widgets/custom_textfield.dart';
import 'package:pawcare/widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PawCare',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hi user, what does you pet need? ',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Expanded(
                    child: CustomTextfield(
                      label: '',
                      hintText: 'Search Products',
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      fixedSize: const Size(100, 55),
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                      side: const BorderSide(
                        color: Color(0xFF34716B),
                        width: 1.5,
                      ),
                    ),
                    child: const Text(
                      'Filter',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF34716B),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF34716B),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Weelky Food Sale',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Up to 30% off',
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF34716B),
                      ),
                      child: const Text('Shop now'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Categories',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  CategoryBox(name: 'Food'),
                  SizedBox(width: 10),
                  CategoryBox(name: 'Toys'),
                  SizedBox(width: 10),
                  CategoryBox(name: 'Accessories'),
                  SizedBox(width: 10),
                  CategoryBox(name: 'Health'),
                  SizedBox(width: 10),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Popular Products',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisExtent: 300,
                  childAspectRatio: 0.65,
                ),
                itemBuilder: (context, index) {
                  final products = [
                    ['Dog Food 2 kg', 'Rs. 24.99'],
                    ['Cat Bed', 'Rs. 32.00'],
                    ['Pet Toy', 'Rs. 15.00'],
                    ['Pet Shampoo', 'Rs. 18.00'],
                    ['Cat Food', 'Rs. 20.00'],
                    ['Pet Bowl', 'Rs. 12.00'],
                  ];
                  return ProductCard(
                    name: products[index][0],
                    price: products[index][1],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
