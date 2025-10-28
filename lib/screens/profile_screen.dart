import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final userRef = user != null ? FirebaseDatabase.instance.ref('users/${user.uid}') : null;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (userRef != null)
              StreamBuilder(
                stream: userRef.onValue,
                builder: (context, snapshot) {
                  String username = '-';
                  if (snapshot.hasData) {
                    final val = (snapshot.data as DatabaseEvent).snapshot.value;
                    if (val is Map && val['username'] != null) {
                      username = val['username'].toString();
                    }
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Username: $username'),
                      const SizedBox(height: 8),
                      Text('Email: ${user?.email ?? '-'}'),
                    ],
                  );
                },
              )
            else
              Text('Email: ${user?.email ?? '-'}'),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
                }
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}


