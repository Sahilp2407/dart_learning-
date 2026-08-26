void createProfile(String id, {required String name, String role = 'Student'}) {
  print('User Record -> ID: $id, Name: $name, Role: $role');
}
int calculateSquare(int number) => number * number;

void runTask(void Function() callback) {
  print('Starting background task...');
  callback();
  print('Task finished.');
}

int Function(int) multiplier(int factor) {
  return (int val) => val * factor;
}

class FunctionsModule {
  static void run() {
    print('=== 05. Functions & Scope ===');

    createProfile('STU-101', name: 'Ananya');
    createProfile('ADM-002', name: 'Vikram', role: 'Administrator');

    int inputVal = 7;
    print('Square of $inputVal is: ${calculateSquare(inputVal)}');

    runTask(() {
      print('  -> Anonymous callback executed inside higher-order function');
    });
    var doubleIt = multiplier(2);
    var tripleIt = multiplier(3);
    print('Closure doubleIt(5): ${doubleIt(5)}');
    print('Closure tripleIt(5): ${tripleIt(5)}');
    }
}