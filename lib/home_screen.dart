import 'package:flutter/material.dart';
import 'package:google_auth/provider/AuthProvider.dart';
import 'package:provider/provider.dart';
import 'google_auth_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;

    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => GoogleAuthScreen()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Text("👋 Hello ${user?.displayName ?? 'User'}!"),
      ),
    );
  }
}
