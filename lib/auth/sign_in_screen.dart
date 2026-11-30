import 'package:flutter/material.dart';
import 'package:foodexpress/auth/sign_up_screen.dart';
import 'package:foodexpress/common_widgets/bottom_nav.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  late final FocusNode _passwordFocusNode;
  final _formKey = GlobalKey<FormState>();
  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const BottomNav()),
      (route) => false,
    );
  }

  @override
  void initState() {
    _passwordFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Form(
        key: _formKey,
        child: ListView(
          physics: ClampingScrollPhysics(),
          padding: EdgeInsets.all(15),
          children: [
            Text('Demo only: no account is required or verified.'),
            // Email
            TextFormField(
              keyboardType: TextInputType.emailAddress,
              textCapitalization: TextCapitalization.none,
              autocorrect: false,
              textInputAction: TextInputAction.next,
              onFieldSubmitted: (_) =>
                  FocusScope.of(context).requestFocus(_passwordFocusNode),
              decoration: InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                labelText: "Enter email",
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter email....";
                }
                if (value.length < 4) {
                  return "please provide longer email....";
                }
                return null;
              },
            ),
            // Password
            TextFormField(
              focusNode: _passwordFocusNode,
              obscureText: true,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                labelText: "Enter password",
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter password....";
                }
                if (value.length < 4) {
                  return "please provide longer password....";
                }
                return null;
              },
            ),
            ElevatedButton(
              onPressed: () => _submit(),
              child: Text("Log In"),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUpScreen()),
                );
              },
              child: Text("Sign Up Instead"),
            ),
          ],
        ),
      ),
    ));
  }
}
