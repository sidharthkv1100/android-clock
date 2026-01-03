import 'dart:async';
import 'dart:io';

void main() {
  while (true) {
    print("\n===== CLOCK APP =====");
    print("1. Show Current Time");
    print("2. Set Alarm");
    print("3. Stopwatch");
    print("4. Timer");
    print("5. Exit");
    stdout.write("Choose an option: ");

    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        showCurrentTime();
        break;
      case 2:
        setAlarm();
        break;
      case 3:
        stopwatch();
        break;
      case 4:
        timer();
        break;
      case 5:
        print("Exiting Clock App ");
        return;
      default:
        print("Invalid option!");
    }
  }
}

void showCurrentTime() {
  DateTime now = DateTime.now();
  print("\nCurrent Time: ${now.hour}:${now.minute}:${now.second}");
}

// ---------------- ALARM ----------------
void setAlarm() {
  stdout.write("Enter alarm time (HH MM): ");
  var input = stdin.readLineSync(
