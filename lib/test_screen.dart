import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(onPressed: () {
         // UserModel user1  = UserModel(name: "John Doe", email: "johndoe@gmail.com");
         // UserModel user2  = UserModel(name: "John Doe", email: "johndoe@gmail.com");
         //
         // bool isEqual = user1 == user2;
         // print(isEqual);
         // print('${user1.hashCode} = ${user2.hashCode}');
        }, child: Text('Tap')),
      ),
    );
  }
}

// class UserModel extends Equatable{
//   String name;
//   String email;
//
//   UserModel({required this.name, required this.email});
//
//   @override
//   List<Object?> get props => [name, email];
// }
