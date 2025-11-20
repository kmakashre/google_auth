import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/AuthProvider.dart';

class GoogleAuthScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Google Auth")),
      body: Center(
        child: auth.isLoading
            ? CircularProgressIndicator()
            : auth.user == null
            ? ElevatedButton(
          onPressed: () => auth.signInWithGoogle(),
          child: Text("Login with Google"),
        )
            : Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Welcome ${auth.user!.displayName}"),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => auth.signOut(),
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
