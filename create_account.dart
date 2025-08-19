import 'dart:convert';
import 'dart:io';

import 'package:social/main.dart';

void createAccount() async {
  String username = input(label: "username", min: 4);
  String email = input(label: "email", min: 4);
  String password = input(label: "password", min: 6);

  var dir = Directory("users");
  if (!await dir.exists()) {
    await dir.create(recursive: true);
  }

  var userFile = File("users/$username.json");

  if (!await userFile.exists()) {
    Map user = {"username": username, "email": email, "password": password};
    userFile.writeAsString(jsonEncode(user));

    print("User created successfully");
  } else {
    print("User with username already exist");
  }
}
