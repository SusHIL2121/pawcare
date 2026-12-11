import 'package:material_ui/material_ui.dart';
import 'package:pawcare/pages/dashboard_page.dart';
import 'package:pawcare/pages/register_page.dart';
import 'package:pawcare/widgets/custom_button.dart';
import 'package:pawcare/widgets/custom_textfield.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(height: 100),
                //app logo
                Image.asset(
                  'assets/images/pawcare_logo.png',
                  height: 100,
                  width: 100,
                ),
                SizedBox(height: 5),
                // Login text
                Text(
                  'Log in',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF176b67),
                  ),
                ),
                Text(
                  'Welcome back! Lets take care of your paw',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF176b67),
                  ),
                ),
                //for email
                CustomTextfield(
                  label: 'Email',
                  hintText: 'Enter your email',
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 17),
                //for password
                CustomTextfield(
                  label: 'Password',
                  hintText: 'Enter your password',
                  obscureText: true,
                ),
                SizedBox(height: 2),
                //for forgot password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // Handle forgot password logic here
                    },
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Color(0xFF176b67),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5),
                // login
                CustomButton(
                  text: 'Log in',
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DashboardPage(), // Replace with your dashboard page
                      ),
                    );
                  },
                ),
                SizedBox(height: 10),

                // for Create account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t have an account?',
                      style: TextStyle(color: Colors.black),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegisterPage(),
                          ),
                        );
                      },
                      child: Text(
                        'Create Account',
                        style: TextStyle(
                          color: Color(0xFF176b67),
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
