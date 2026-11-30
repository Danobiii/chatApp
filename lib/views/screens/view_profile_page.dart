import 'package:chat_app/services/chat/auth_services.dart';
import 'package:chat_app/services/chat/chat_services.dart';
import 'package:chat_app/views/screens/starred_message_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ViewProfilePage extends StatefulWidget {
  final String receiverID;
  ViewProfilePage({super.key, required this.receiverID});

  @override
  State<ViewProfilePage> createState() => _ViewProfilePageState();
}

class _ViewProfilePageState extends State<ViewProfilePage> {
  final ChatServices _chatServices = ChatServices();

  final AuthServices _authServices = AuthServices();
  late final Stream<int> _getStarredMessageCountStream;
  @override
  void initState() {
    super.initState();
    String currentUserID = _authServices.getCurrentuser()!.uid;
    _getStarredMessageCountStream = _chatServices.getStarredMessageCount(
      currentUserID,
      widget.receiverID,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
              final messageId = Navigator.push<String>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StarredMessageScreen(receiverID: widget.receiverID,),
                    
                  ),
                  
                );
                // if (messageId != null) _scrollToMessage(messageId);
              },
              child: Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6.r),
                  color: Colors.black,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.white),
                        SizedBox(width: 6.w),
                        Text(
                          "Starred Messages",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),

                    StreamBuilder<int>(
                      stream: _getStarredMessageCountStream,
                      builder: (context, snapshot) {
                        final int count = snapshot.data ?? 0;
                        if (snapshot.hasError) {
                          debugPrint('starred count error: ${snapshot.error}');
                        }
                        debugPrint(
                          'starred: state=${snapshot.connectionState} data=${snapshot.data} error=${snapshot.error}',
                        );

                        return Row(
                          children: [
                            Text(
                              count == 0 ? "None" : "$count",
                              style: TextStyle(color: Colors.white),
                            ),
                            Icon(Icons.chevron_right, color: Colors.white),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
