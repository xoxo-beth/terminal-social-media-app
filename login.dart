import 'dart:convert';
import 'dart:io';

import 'package:social/main.dart';

void login() async {
  String username = input(label: "username", min: 4);
  String password = input(label: "password", min: 6);

  try {
    var userfile = File("users/$username.json");
    if (await userfile.exists()) {
      var userData = jsonDecode(await userfile.readAsString());

      if (userData is Map && userData['password'] == password) {
        var userDir = Directory("user");
        if (!await userDir.exists()) {
          await userDir.create(recursive: true);
        }
        var login = File("users/login.json");
        login.writeAsString(jsonEncode(userData));
        print("Login successfully");
      } else {
        print("Invalid Password");
      }
    } else {
      print("You have not logged in");
    }
  } catch (e) {
    return null;
  }
}
