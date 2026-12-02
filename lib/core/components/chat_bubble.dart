import 'package:chat_app/services/chat/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class ChatBubble extends StatefulWidget {
  final String message;
  final bool isCurrentUser;
  final bool? isRead;
  final String? scrollToMessageId;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isCurrentUser,
    this.isRead,
    this.scrollToMessageId,
  });

  @override
  State<ChatBubble> createState() => _ChatBubbleState();
}

class _ChatBubbleState extends State<ChatBubble> {
  // final AuthServices _authServices = AuthServices();

  @override
  Widget build(BuildContext context) {
    // String isCurrentUser = _authServices.getCurrentuser()!.uid;

    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: widget.isCurrentUser ? Colors.green : Colors.grey,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,

        children: [
          GestureDetector(child: Text(widget.message)),
          if (widget.isCurrentUser && widget.isRead != null)
            Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Icon(
                widget.isRead! ? Icons.done_all : Icons.done,
                size: 14,
                color: widget.isRead! ? Colors.blue : Colors.white,
              ),
            ),
        ],
      ),
    );
  }
}
