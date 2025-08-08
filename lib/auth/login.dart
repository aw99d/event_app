
import 'package:event_app/auth/rigester.dart';
import 'package:event_app/widgets/defualt_elevated_button.dart';
import 'package:event_app/widgets/defualt_text_form.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = 'login';

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/image/logo.png',
              height: MediaQuery.sizeOf(context).height * 0.2,
              fit: BoxFit.fill,
            ),
            SizedBox(height: 24),
            DefualtTextForm(
              hintText: 'email',
              controller: emailController,
              prefixIconImageName: 'email',
            ),
            SizedBox(height: 16),
            DefualtTextForm(
              hintText: 'password',
              controller: passwordController,
              prefixIconImageName: 'password',
            ),
            SizedBox(height: 24),
            DefualtElevatedButton(
              label: 'Login',
              onPressed: login
            ),

            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Don’t Have Account ?',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton(onPressed: ()
                => Navigator.of(context).pushReplacementNamed(RigisterScreen.routeName)
                
                , child: Text(' Create Account')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void login() {}
}
