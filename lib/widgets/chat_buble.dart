import 'package:chat_app/constants.dart';

import 'package:flutter/material.dart';

import '../models/message.dart';

class ChatBuble extends StatelessWidget {
  const ChatBuble({
    super.key, required this.message,
  });
  final Message message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.only(left: 15,top: 30,bottom: 30,right: 15),
        margin: EdgeInsets.all(15),


        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(35),
            topRight: Radius.circular(35),
            bottomRight: Radius.circular(35),
          ),
        ),

        // alignment: Alignment.centerLeft,

        child: Text(
         message.message,
          style: TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }
}



class ChatBubleForFriend extends StatelessWidget {
  const ChatBubleForFriend({
    super.key, required this.message,
  });
  final Message message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.only(left: 15,top: 30,bottom: 30,right: 15),
        margin: EdgeInsets.all(15),


        decoration: BoxDecoration(
          color: Color(0xff006d84),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(35),
            topRight: Radius.circular(35),
            bottomLeft: Radius.circular(35),
          ),
        ),

        // alignment: Alignment.centerLeft,

        child: Text(
          message.message,
          style: TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }
}
