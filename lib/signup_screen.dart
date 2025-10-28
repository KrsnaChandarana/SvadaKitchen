import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtl = TextEditingController();
  final _emailCtl = TextEditingController();
  final _passCtl = TextEditingController();

  bool _loading = false;
  String? _error;

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      // Create user in Firebase Auth
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: _emailCtl.text.trim(),
        password: _passCtl.text.trim(),
      );

      // Get user UID
      final uid = credential.user!.uid;

      // Store additional info in Realtime Database
      DatabaseReference userRef =
      FirebaseDatabase.instance.ref().child('users/$uid');

      await userRef.set({
        "username": _usernameCtl.text.trim(),
        "email": _emailCtl.text.trim(),
        "uid": uid,
        "createdAt": DateTime.now().toIso8601String(),
      });

      Navigator.pushReplacementNamed(context, '/home');
    } on FirebaseAuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _usernameCtl.dispose();
    _emailCtl.dispose();
    _passCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign Up')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _usernameCtl,
                  decoration: InputDecoration(labelText: 'Username'),
                  validator: (v) =>
                  (v == null || v.isEmpty) ? 'Enter username' : null,
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _emailCtl,
                  decoration: InputDecoration(labelText: 'Email'),
                  validator: (v) =>
                  (v == null || !v.contains('@')) ? 'Enter valid email' : null,
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _passCtl,
                  decoration: InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: (v) =>
                  (v == null || v.length < 6) ? 'Min 6 characters' : null,
                ),
                SizedBox(height: 20),
                if (_error != null)
                  Text(_error!, style: TextStyle(color: Colors.red)),
                ElevatedButton(
                  onPressed: _loading ? null : _signup,
                  child: _loading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text('Create Account'),
                ),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  child: Text('Already have an account? Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
