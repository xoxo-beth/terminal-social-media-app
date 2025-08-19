import 'dart:convert';
import 'dart:io';

import 'package:social/main.dart';

void addfriend(String username) async {
  String newFriend = input(label: "Friend's username", min: 4);

  var userFile = File("users/$username.json");
  if (await userFile.exists()) {
    Map userData = jsonDecode(await userFile.readAsString());

    List friends = userData["friends"];
    userData["friends"] = friends;

    if (!friends.contains(newFriend)) {
      friends.add(newFriend);

      await userFile.writeAsString(jsonEncode(userData));
      print("$newFriend added to your friends list");
    } else {
      print("$newFriend is already in your friends list");
    }
  } else {
    print("User file not found");
  }
}
