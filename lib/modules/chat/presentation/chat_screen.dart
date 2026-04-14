import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/widgets/message_bubble.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.all(16.w),
            children: const [
              MessageBubble(text: 'Hello!', isMe: true),
              MessageBubble(text: 'Hi! Please share Form-16.', isMe: false),
            ],
          ),
        ),
        const _InputBar(),
      ],
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Row(
        children: [
          SizedBox(width: 12.w),
          const Expanded(child: TextField(decoration: InputDecoration(hintText: 'Type a message'))),
          IconButton(onPressed: () {}, icon: const Icon(Icons.send)),
        ],
      ),
    );
  }
}
