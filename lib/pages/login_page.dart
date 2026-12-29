import 'package:material_ui/material_ui.dart';
import 'package:pawcare/pages/dashboard_page.dart';
import 'package:pawcare/pages/register_page.dart';
import 'package:pawcare/utils/my_snackbar.dart';
import 'package:pawcare/widgets/custom_button.dart';
import 'package:pawcare/widgets/custom_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    if (emailController.text.trim() == 'test@pawcare.com' &&
        passwordController.text == '123456') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardPage()),
      );
    } else {
      MySnackbar.show(
        context,
        'Invalid email or password',
        backgroundColor: Colors.red,
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 100),

                Image.asset(
                  'assets/images/pawcare_logo.png',
                  height: 100,
                  width: 100,
                ),

                const SizedBox(height: 5),

                const Text(
                  'Log in',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF176B67),
                  ),
                ),

                const Text(
                  'Welcome back! Lets take care of your paw',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF176B67),
                  ),
                ),

                const SizedBox(height: 15),

                CustomTextfield(
                  label: 'Email',
                  hintText: 'Enter your email',
                  keyboardType: TextInputType.emailAddress,
                  controller: emailController,
                ),

                const SizedBox(height: 17),

                CustomTextfield(
                  label: 'Password',
                  hintText: 'Enter your password',
                  obscureText: true,
                  controller: passwordController,
                ),

                const SizedBox(height: 2),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Color(0xFF176B67),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                CustomButton(text: 'Log in', onPressed: login),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Don\'t have an account?',
                      style: TextStyle(color: Colors.black),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterPage(),
                          ),
                        );
                      },
                      child: const Text(
                        'Create Account',
                        style: TextStyle(
                          color: Color(0xFF176B67),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
