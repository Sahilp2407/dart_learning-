class ControlFlowModule {
  static void run() {
    print('4. Control Flow');

    int studentMarks = 84;
    String grade;
    if (studentMarks >= 90) {
      grade = 'A+';
    } else if (studentMarks >= 80) {
      grade = 'A';
    } else if (studentMarks >= 70) {
      grade = 'B';
    } else {
      grade = 'C/F';
    }
    print('Student Marks: $studentMarks -> Grade: $grade');

    Object point = (10, 25);
    switch (point) {
      case (int x, int y):
        print('Point coordinates matched: x=$x, y=$y');
        break;
      default:
        print('Other shape');
    }

    List<String> frameworkList = ['Flutter', 'React Native', 'SwiftUI', 'Jetpack Compose'];
    print('Traditional for-loop:');
    for (int idx = 0; idx < frameworkList.length; idx++) {
      print('  [$idx] ${frameworkList[idx]}');
    }

    print('For-in loop:');
    for (var framework in frameworkList) {
      print('  -> $framework');
    }

    int attempt = 1;
    print('While loop execution:');
    while (attempt <= 3) {
      print('  Attempt $attempt successful');
      attempt++;
    }

    int retryCount = 0;
    print('Do-while loop (runs at least once):');
    do {
      print('  Initial attempt performed (retryCount: $retryCount)');
      retryCount++;
    } while (retryCount < 1);

    print('Break & Continue demo (skipping 3, breaking at 6):');
    for (int num = 1; num <= 10; num++) {
      if (num == 3) continue; 
      if (num == 6) break;    
      print('  Current number: $num');
    }

    int speedKm = 60;
    assert(speedKm <= 100, 'Speed limit exceeded!');
    print('Speed check passed: ${speedKm}km/h');
  }
}