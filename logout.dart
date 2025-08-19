import 'dart:io';

void logout() async {
  try {
    var login = File("users/login.json");
    if (await login.exists()) {
      await login.delete();
      print("Logout successful");
    } else {
      print("You don't have an account here");
    }
  } catch (e) {
    return null;
  }
}
