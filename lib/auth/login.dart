import 'package:event_app/auth/rigester.dart';
import 'package:event_app/firebase-serviec.dart';
import 'package:event_app/home_screen.dart';
import 'package:event_app/l10n/app_localizations.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:event_app/providers/user_provider.dart';
import 'package:event_app/ui_utils.dart';
import 'package:event_app/widgets/defualt_elevated_button.dart';
import 'package:event_app/widgets/defualt_text_form.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = 'login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    SetiingsProviders setiingsProviders = Provider.of<SetiingsProviders>(
      context,
    );

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: formKey,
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
                volditer: (value) {
                  if (value == null || value.length < 5) {
                    return ' Invalid Email';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              DefualtTextForm(
                hintText: 'password',
                controller: passwordController,
                prefixIconImageName: 'password',
                volditer: (value) {
                  if (value == null || value.length < 8) {
                    return ' Password Is Must Be At Least  8 Characters';
                  }
                  return null;
                },
                isPassword: true,
              ),
              SizedBox(height: 24),
              DefualtElevatedButton(label: AppLocalizations.of(context)!.login, onPressed: login),

              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don’t Have Account ?',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  TextButton(
                    onPressed:
                        () => Navigator.of(
                          context,
                        ).pushReplacementNamed(RigisterScreen.routeName),
                    child: Text(AppLocalizations.of(context)!.createAccount),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void login() {
    if (formKey.currentState!.validate()) {
      FirebaseServiec.login(
            email: emailController.text,
            password: passwordController.text,
          )
          .then((user) {
            Provider.of<UserProvider>(
              context,
              listen: false,
            ).updateUserCurrent(user);
            Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
          })
          .catchError((error) {
            String? errorMessage;
            if (error is FirebaseException) {
              errorMessage = error.message;
            }
            UiUtils.showErrorMessage(errorMessage);
          });
    }
  }
}
