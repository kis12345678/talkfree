import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/message_model.dart';
import 'package:uuid/uuid.dart';

class ChatInput extends StatefulWidget {
  final String chatPath;
  final String currentUser;
  final String receiverId;
  const ChatInput(
      {super.key, required this.chatPath, required this.currentUser, required this.receiverId});

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  final ctrl = TextEditingController();

  void sendMessage() async {
    if (ctrl.text.trim().isEmpty) return;
    final id = const Uuid().v4();
    final msg = Message(
        id: id,
        senderId: widget.currentUser,
        receiverId: widget.receiverId,
        text: ctrl.text.trim(),
        imageUrl: null,
        timestamp: DateTime.now());
    await FirebaseFirestore.instance
        .collection("chats/${widget.chatPath}/messages")
        .doc(id)
        .set(msg.toMap());
    ctrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      color: Theme.of(context).colorScheme.surface,
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.attach_file),
            color: Colors.grey,
          ),
          Expanded(
            child: TextField(
              controller: ctrl,
              decoration: InputDecoration(
                hintText: "Type a message",
                filled: true,
                fillColor: Theme.of(context).colorScheme.surfaceVariant,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt),
            color: Colors.grey,
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            onPressed: sendMessage,
            mini: true,
            backgroundColor: Colors.green,
            child: const Icon(Icons.send, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
