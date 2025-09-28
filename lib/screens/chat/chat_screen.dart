import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import '../../models/message_model.dart';
import '../../widgets/message_bubble.dart';
import '../../widgets/chat_input.dart';

class ChatScreen extends StatelessWidget {
  final String receiverId;
  final String receiverEmail;
  const ChatScreen({super.key, required this.receiverId, required this.receiverEmail});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser!;
    final chatId = [currentUser.uid, receiverId]..sort();
    final chatPath = chatId.join("_");

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(receiverEmail),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.videocam)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.call)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection("chats/$chatPath/messages")
                  .orderBy("timestamp", descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data!.docs;
                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  itemCount: docs.length,
                  itemBuilder: (context, i) {
                    final msg = Message.fromMap(docs[i].data());
                    final time = DateFormat('HH:mm').format(msg.timestamp);
                    return MessageBubble(
                        isMe: msg.senderId == currentUser.uid, text: msg.text, time: time);
                  },
                );
              },
            ),
          ),
          ChatInput(chatPath: chatPath, currentUser: currentUser.uid, receiverId: receiverId),
        ],
      ),
    );
  }
}
