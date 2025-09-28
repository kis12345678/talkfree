import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'chat_screen.dart';
import '../auth/login_screen.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser!;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text("Chats"),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
        actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (_) => const LoginScreen()));
              },
              icon: const Icon(Icons.logout))
        ],
      ),
      body: ListView.builder(
        itemCount: 5, // Demo chats
        itemBuilder: (context, index) {
          final demoUsers = [
            {"id": "demo1", "email": "alice@example.com", "name": "Alice"},
            {"id": "demo2", "email": "bob@example.com", "name": "Bob"},
            {"id": "demo3", "email": "charlie@example.com", "name": "Charlie"},
            {"id": "demo4", "email": "diana@example.com", "name": "Diana"},
            {"id": "demo5", "email": "eve@example.com", "name": "Eve"},
          ];
          final demoUser = demoUsers[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green,
              child: Text(
                demoUser["name"]![0],
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(
              demoUser["name"]!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text("Last message preview..."),
            trailing: const Text("12:30 PM"),
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => ChatScreen(
                          receiverId: demoUser["id"]!,
                          receiverEmail: demoUser["email"]!)));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new chat
        },
        child: const Icon(Icons.message),
      ),
    );
  }
}
