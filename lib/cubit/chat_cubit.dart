import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:chat_app/models/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';

import '../constants.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial()) {}
  StreamSubscription<QuerySnapshot>? _sub;
 final CollectionReference _messages = FirebaseFirestore.instance.collection(
    kMessageCollection,
  );
 void startListener(){
   emit(ChatLoading());
   _sub = _messages.orderBy(kCreatedAt,descending: true).snapshots().listen((snapshot){
     final msg = snapshot.docs.map((doc)=>Message.fromJson(doc)).toList();
     emit(ChatLoaded(messages: msg));
   },onError: (err) {
     emit(ChatFailure(errorMessage: err.toString()));
   } );
 }

}
