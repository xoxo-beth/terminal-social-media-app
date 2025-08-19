import 'package:social/exit.dart';
import 'package:social/friend.dart';
import 'package:social/logout.dart';
import 'package:social/main.dart';
import 'package:social/login.dart';
import 'package:social/create_account.dart';

void entry() async {
  var user = await auth();

  if (user == null) {
    print("Hello welcome to Viva");
    print("What do you want to do?\n ");
    print("A: Login");
    print("B: Create Account");
    print("C: Log out");
    print("D: Exit");
    print("");
    String? opt = input(label: "Opt a,b,c and d", min: 1);
    print("You entered: '$opt'");

    switch (opt?.toLowerCase().trim()) {
      case 'a':
        login();
      case 'b':
        createAccount();
      case 'c':
        logout();
      default:
        return;
    }
  } else {
    print("Hello welcome ${user['username']}");

    print("What do you want to do?\n ");
    print("A: Chat");
    print("B: Friend");
    print("C: Add/Remove Friend");
    print("D: Log out");
    print("E: Exit");
    print("");
    String? opt = input(label: "Opt a,b,c and d", min: 1);
    print("You entered: '$opt'");

    switch (opt?.toLowerCase().trim()) {
      case 'a':
        login();
      case 'b':
        createAccount();
      case 'c':
        String username = "anjie";
        addfriend(username);
      case 'd':
        logout();
      case 'e':
        exit();
      default:
        return;
    }
  }
}
