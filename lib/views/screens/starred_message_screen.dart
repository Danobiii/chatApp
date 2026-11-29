import 'package:chat_app/core/components/chat_bubble.dart';
import 'package:chat_app/core/messagefields.dart';
import 'package:chat_app/services/chat/auth_services.dart';
import 'package:chat_app/services/chat/chat_services.dart';
import 'package:chat_app/views/screens/chat_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StarredMessageScreen extends StatefulWidget {
  final String receiverID;
  const StarredMessageScreen({super.key, required this.receiverID});

  @override
  State<StarredMessageScreen> createState() => _StarredMessageScreenState();
}

class _StarredMessageScreenState extends State<StarredMessageScreen> {
  final ChatServices _chatServices = ChatServices();
  final AuthServices _authServices = AuthServices();
  late final Stream<QuerySnapshot> _starredMessageStream;

  @override
  void initState() {
    super.initState();
    final currentUserID = _authServices.getCurrentuser()!.uid;
    _starredMessageStream = _chatServices.getStarredMessages(
      currentUserID,
      widget.receiverID,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Starred Messgaes")),
      body: StreamBuilder<QuerySnapshot>(
        stream: _starredMessageStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(child: Text('No starred messages'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              return _buildStarredMessage(docs[i]);
            },
          );
        },
      ),
    );
  }

  Widget _buildStarredMessage(DocumentSnapshot doc) {
    debugPrint('building starred: ${doc.data()}');
    final data = doc.data() as Map<String, dynamic>;
    final isCurrentUser =
        data[MessageFields.senderID] == _authServices.getCurrentuser()!.uid;

    var alignment = isCurrentUser
        ? Alignment.centerRight
        : Alignment.centerLeft;

    return Align(
      alignment: alignment,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: isCurrentUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.75,
            ),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(
                  context,
                 
                );
              },
              child: ChatBubble(
                message: data[MessageFields.text],
                isCurrentUser: isCurrentUser,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
