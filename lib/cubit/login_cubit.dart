import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

 Future<void> loginUser({required String email,required String password}) async{
   try {
     emit(LoginLoading());
     final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
       email: email,
       password: password,
     );
     emit(LoginSuccess());
   } on FirebaseAuthException catch (e) {
     String message = '';
     if (e.code == 'user-not-found') {
       message = 'No user found for that email.';
     } else if (e.code == 'wrong-password') {
       message = 'Wrong password provided for that user.';
     } else {
       message = 'Invalid email or password';
     }
     emit(LoginFailure(errorMessage: message));
   } catch (e){
     emit(LoginFailure(errorMessage: 'There was an error'));
   }

 }

}
