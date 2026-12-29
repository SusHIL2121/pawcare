import 'package:material_ui/material_ui.dart';
import 'package:pawcare/pages/login_page.dart';
import 'package:pawcare/widgets/custom_button.dart';
import 'package:pawcare/widgets/custom_textfield.dart';

class RegisterPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //back button
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Column(
                    children: [
                      //app logo
                      Image.asset(
                        'assets/images/pawcare_logo.png',
                        height: 100,
                        width: 100,
                      ),
                      const SizedBox(height: 5),
                      // Register text
                      const Text(
                        'Register',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF176b67),
                        ),
                      ),
                      const Text(
                        'Create your account to get started!',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF176b67),
                        ),
                      ),
                      // name
                      const CustomTextfield(
                        label: 'Name',
                        hintText: 'Enter your name',
                      ),
                      const SizedBox(height: 17),
                      // email
                      const CustomTextfield(
                        label: 'Email',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 17),
                      //dob
                      CustomTextfield(
                        label: 'Date of Birth',
                        hintText: 'MM/DD/YYYY',
                        readOnly: true,
                        suffixIcon: const Icon(Icons.calendar_today),
                        onTap: () {
                          showDatePicker(
                            context: context,
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                        },
                      ),
                      // password
                      const CustomTextfield(
                        label: 'Password',
                        hintText: 'Enter your password',
                        obscureText: true,
                      ),
                      const SizedBox(height: 17),
                      // account created
                      CustomButton(
                        text: 'Create Account',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(), // Replace with your login page
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
