import 'dart:convert';
import 'dart:io';

input({required String label, required int min, String type = "String"}) {
  String? value;
  do {
    print("Enter your $label: ");
    value = stdin.readLineSync();
  } while (value == null || value.isEmpty || value.length < min);
  if (type == "String") {
    return value;
  } else if (type == "int") {
    if (int.tryParse(value) == null) {
      return input(label: label, min: min);
    } else {
      return int.parse(value);
    }
  }
}

auth() async {
  try {
    var login = File("users/login.json");
    if (await login.exists()) {
      var userData = jsonDecode(await login.readAsString());
      if (userData is Map) {
        return userData;
      } else {
        return null;
      }
    } else {
      return null;
    }
  } catch (e) {
    return null;
  }
}
